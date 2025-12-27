function changeCategory1(num) {
    const categoryMap = {
        1: "学部概况",
        2: "师资队伍",
        3: "本科教学",
        4: "研究生培养",
        5: "科学研究",
        6: "党群园地",
        7: "学生工作",
        8: "校友工作",
        9: "合作交流",
        10: "其他"
    };
    return categoryMap[num] || "";
}


function changeCategory2(num1, num2) {
    const categoryMap = {
        1: {
            1: "学部简介",
            2: "学部领导",
            3: "学部机构"
        },
        2: {
            1: "师资概况",
            2: "知名学者",
            3: "兼职教师",
            4: "教师名录",
            5: "人才引进"
        },
        3: {
            1: "教务通知",
            2: "专业介绍",
            3: "培养方案",
            4: "毕业设计",
            5: "规章制度"
        },
        4: {
            1: "通知公告",
            2: "学位点介绍",
            3: "招生信息",
            4: "导师介绍"
        },
        5: {
            1: "科研动态",
            2: "科研平台",
            3: "科研团队",
            4: "科研成果",
            5: "学术讲座"
        },
        6: {
            1: "工会动态",
            2: "党建动态",
            3: "组织建设",
            4: "理论学习"
        },
        7: {
            1: "通知公告",
            2: "学工动态",
            3: "团学动态",
            4: "就业服务",
            5: "学生风采"
        },
        8: {
            1: "校友动态",
            2: "校友风采"
        },
        9: {
            1: "国际交流",
            2: "部企合作",
            3: "产教融合",
            4: "科普基地"
        },
        10: {
            1: "其他"
        }
    };

    return categoryMap[num1][num2] || "";
}

function changeStatus(num) {
    const statusMap = {
        0: "草稿",
        1: "发布",
    };
    return statusMap[num] || "";
}

function changeTime(timestamp ) {
    if (!timestamp) {
        return "未发布";
    }
    const date = new Date(timestamp);

// 获取本地时间的各个部分
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

// 格式化为 YYYY/MM/DD HH:MM:SS（本地时间）
    return `${year}/${month}/${day} ${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
}



