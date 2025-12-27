package com.lyj.util;

import java.lang.management.ManagementFactory;
import java.net.InetAddress;
import java.net.NetworkInterface;
import java.util.concurrent.ThreadLocalRandom;
import java.util.concurrent.TimeUnit;

/**
 * 雪花算法ID生成器
 * 结构：0(1位) + 时间戳(41位) + 数据中心ID(5位) + 机器ID(5位) + 序列号(12位)
 * 最多支持32个数据中心，每个数据中心32台机器
 * 同一毫秒最多生成4096个ID
 */
public class SnowflakeIdGenerator {

    // ============================== 基础配置 ==============================
    /** 起始时间戳 (2020-01-01 00:00:00) */
    private final long twepoch = 1577808000000L;

    /** 机器ID所占的位数 */
    private final long workerIdBits = 5L;

    /** 数据中心ID所占的位数 */
    private final long datacenterIdBits = 5L;

    /** 序列号所占的位数 */
    private final long sequenceBits = 12L;

    // ============================== 最大值 ==============================
    /** 支持的最大机器ID，结果是31 */
    private final long maxWorkerId = -1L ^ (-1L << workerIdBits);

    /** 支持的最大数据中心ID，结果是31 */
    private final long maxDatacenterId = -1L ^ (-1L << datacenterIdBits);

    /** 支持的最大序列号，结果是4095 */
    private final long maxSequence = -1L ^ (-1L << sequenceBits);

    // ============================== 移位偏移量 ==============================
    /** 机器ID向左移12位 */
    private final long workerIdShift = sequenceBits;

    /** 数据中心ID向左移17位(12+5) */
    private final long datacenterIdShift = sequenceBits + workerIdBits;

    /** 时间戳向左移22位(5+5+12) */
    private final long timestampLeftShift = sequenceBits + workerIdBits + datacenterIdBits;

    // ============================== 工作变量 ==============================
    /** 数据中心ID(0~31) */
    private final long datacenterId;

    /** 机器ID(0~31) */
    private final long workerId;

    /** 序列号(0~4095) */
    private long sequence = 0L;

    /** 上次生成ID的时间戳 */
    private long lastTimestamp = -1L;

    // ============================== 构造器 ==============================
    /**
     * 构造函数
     * @param workerId 机器ID (0~31)
     * @param datacenterId 数据中心ID (0~31)
     */
    public SnowflakeIdGenerator(long workerId, long datacenterId) {
        if (workerId > maxWorkerId || workerId < 0) {
            throw new IllegalArgumentException(
                    String.format("worker Id can't be greater than %d or less than 0", maxWorkerId));
        }
        if (datacenterId > maxDatacenterId || datacenterId < 0) {
            throw new IllegalArgumentException(
                    String.format("datacenter Id can't be greater than %d or less than 0", maxDatacenterId));
        }
        this.workerId = workerId;
        this.datacenterId = datacenterId;
    }

    /**
     * 自动获取机器ID和数据中心ID的构造函数
     */
    public SnowflakeIdGenerator() {
        this.datacenterId = getDatacenterId(maxDatacenterId);
        this.workerId = getMaxWorkerId(datacenterId, maxWorkerId);
    }

    // ============================== 核心方法 ==============================
    /**
     * 生成下一个ID（线程安全）
     * @return SnowflakeId
     */
    public synchronized long nextId() {
        long timestamp = timeGen();

        // 如果当前时间小于上一次ID生成的时间戳，说明系统时钟回退过，抛出异常
        if (timestamp < lastTimestamp) {
            throw new RuntimeException(
                    String.format("Clock moved backwards. Refusing to generate id for %d milliseconds",
                            lastTimestamp - timestamp));
        }

        // 如果是同一时间生成的，则进行序列号递增
        if (lastTimestamp == timestamp) {
            sequence = (sequence + 1) & maxSequence;
            // 序列号溢出，等待下一毫秒
            if (sequence == 0) {
                timestamp = tilNextMillis(lastTimestamp);
            }
        } else {
            // 时间戳改变，序列号重置
            sequence = ThreadLocalRandom.current().nextLong(0, 2);
        }

        // 更新上次生成ID的时间戳
        lastTimestamp = timestamp;

        // 移位并通过或运算拼到一起组成64位的ID
        return ((timestamp - twepoch) << timestampLeftShift)
                | (datacenterId << datacenterIdShift)
                | (workerId << workerIdShift)
                | sequence;
    }

    /**
     * 生成下一个ID（字符串形式）
     * @return 字符串形式的ID
     */
    public String nextIdStr() {
        return Long.toString(nextId());
    }

    /**
     * 阻塞到下一个毫秒，直到获得新的时间戳
     * @param lastTimestamp 上次生成ID的时间戳
     * @return 当前时间戳
     */
    protected long tilNextMillis(long lastTimestamp) {
        long timestamp = timeGen();
        while (timestamp <= lastTimestamp) {
            timestamp = timeGen();
        }
        return timestamp;
    }

    /**
     * 返回当前时间，以毫秒为单位
     * @return 当前时间(毫秒)
     */
    protected long timeGen() {
        return System.currentTimeMillis();
    }

    // ============================== 工具方法 ==============================
    /**
     * 解析ID，获取ID的各个组成部分
     * @param id 雪花算法ID
     * @return 包含时间戳、数据中心ID、机器ID、序列号的数组
     */
    public long[] parseId(long id) {
        long timestamp = (id >> timestampLeftShift) + twepoch;
        long datacenterId = (id >> datacenterIdShift) & ((-1L << datacenterIdBits) ^ -1L);
        long workerId = (id >> workerIdShift) & ((-1L << workerIdBits) ^ -1L);
        long sequence = id & ((-1L << sequenceBits) ^ -1L);

        return new long[]{timestamp, datacenterId, workerId, sequence};
    }

    /**
     * 获取生成ID的时间
     * @param id 雪花算法ID
     * @return 生成时间的时间戳
     */
    public long getGenerateTime(long id) {
        return (id >> timestampLeftShift) + twepoch;
    }

    /**
     * 获取数据中心ID
     * @param id 雪花算法ID
     * @return 数据中心ID
     */
    public long getDatacenterIdFromId(long id) {
        return (id >> datacenterIdShift) & ((-1L << datacenterIdBits) ^ -1L);
    }

    /**
     * 获取机器ID
     * @param id 雪花算法ID
     * @return 机器ID
     */
    public long getWorkerIdFromId(long id) {
        return (id >> workerIdShift) & ((-1L << workerIdBits) ^ -1L);
    }

    // ============================== 自动获取机器ID的方法 ==============================
    /**
     * 获取 maxWorkerId
     */
    protected static long getMaxWorkerId(long datacenterId, long maxWorkerId) {
        StringBuilder mpid = new StringBuilder();
        mpid.append(datacenterId);
        String name = ManagementFactory.getRuntimeMXBean().getName();
        if (name != null && !name.isEmpty()) {
            // GET jvmPid
            mpid.append(name.split("@")[0]);
        }
        // MAC + PID 的 hashcode 获取16个低位
        return (mpid.toString().hashCode() & 0xffff) % (maxWorkerId + 1);
    }

    /**
     * 获取数据中心ID
     */
    protected static long getDatacenterId(long maxDatacenterId) {
        long id = 0L;
        try {
            InetAddress ip = InetAddress.getLocalHost();
            NetworkInterface network = NetworkInterface.getByInetAddress(ip);
            if (network == null) {
                id = 1L;
            } else {
                byte[] mac = network.getHardwareAddress();
                if (mac != null) {
                    id = ((0x000000FF & (long) mac[mac.length - 1])
                            | (0x0000FF00 & (((long) mac[mac.length - 2]) << 8))) >> 6;
                    id = id % (maxDatacenterId + 1);
                }
            }
        } catch (Exception e) {
            id = 1L;
        }
        return id;
    }

    // ============================== 测试方法 ==============================
//    public static void main(String[] args) {
//        // 测试用例
//        SnowflakeIdGenerator idWorker = new SnowflakeIdGenerator(1, 1);
//
//        System.out.println("开始生成ID...");
//        long startTime = System.currentTimeMillis();
//
//        // 生成10个ID
//        for (int i = 0; i < 10; i++) {
//            long id = idWorker.nextId();
//            long[] parts = idWorker.parseId(id);
//
//            System.out.println("====================================");
//            System.out.println("生成的ID: " + id);
//            System.out.println("ID字符串: " + idWorker.nextIdStr());
//            System.out.println("生成时间: " + parts[0] + " (" + new java.util.Date(parts[0]) + ")");
//            System.out.println("数据中心ID: " + parts[1]);
//            System.out.println("机器ID: " + parts[2]);
//            System.out.println("序列号: " + parts[3]);
//            System.out.println("二进制: " + Long.toBinaryString(id));
//        }
//
//        // 性能测试
//        System.out.println("\n性能测试...");
//        int count = 100000;
//        startTime = System.currentTimeMillis();
//        for (int i = 0; i < count; i++) {
//            idWorker.nextId();
//        }
//        long endTime = System.currentTimeMillis();
//        System.out.println("生成 " + count + " 个ID耗时: " + (endTime - startTime) + "ms");
//        System.out.println("平均每秒生成: " + (count * 1000L / (endTime - startTime)) + " 个ID");
//    }
}