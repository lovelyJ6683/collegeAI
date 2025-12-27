package com.lyj.pojo;

import com.alibaba.fastjson.annotation.JSONField;
import com.alibaba.fastjson.annotation.JSONType;
import com.alibaba.fastjson.serializer.SerializerFeature;
import com.alibaba.fastjson.serializer.ToStringSerializer;

import java.util.Date;

public class Article {


   @JSONField(serializeUsing = ToStringSerializer.class)
    private Long id;


    private String title;   //标题

    private String content; //内容

    private Integer category_1;   //文章1级分区

    private Integer category_2;   //文章2级分区

    private Date releaseTime;   //发表时间

    private Long viewCount; //浏览次数

    private Integer status; //发布状态  0：未发布  1：已发布

    public Article() {
    }

    // 修改构造函数参数以匹配新字段
   public Article(Long id, String title, String content, Integer category_1, Integer category_2, Date releaseTime, Long viewCount, Integer status) {
        this.id = id;
        this.title = title;
        this.content = content;
        this.category_1 = category_1;
        this.category_2 = category_2;
        this.releaseTime = releaseTime;
        this.viewCount = viewCount;
        this.status = status;
    }

    // Getter方法
    public Long getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getContent() {
        return content;
    }

    public Date getReleaseTime() {
        return releaseTime;
    }

    public Long getViewCount() {
        return viewCount;
    }

    public Integer getCategory_1() {
        return category_1;
    }

    public Integer getCategory_2() {
        return category_2;
    }

    public Integer getStatus() {
        return status;
    }

    // Setter方法
    public void setId(Long id) {
        this.id = id;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public void setReleaseTime(Date releaseTime) {
        this.releaseTime = releaseTime;
    }

    public void setViewCount(Long viewCount) {
        this.viewCount = viewCount;
    }

    // 更新setter方法名以匹配字段名
    public void setCategory_1(Integer category_1) {
        this.category_1 = category_1;
    }

    public void setCategory_2(Integer category_2) {
        this.category_2 = category_2;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public String toString() {
        return "Article{" +
                "id=" + id +
                ", title='" + title + '\'' +
                ", content='" + content + '\'' +
                ", category_1=" + category_1 +
                ", category_2=" + category_2 +
                ", releaseTime=" + releaseTime +
                ", viewCount=" + viewCount +
                ", status=" + status +
                '}';
    }

}
