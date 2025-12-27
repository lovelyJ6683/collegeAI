<%@ page contentType="text/html;charset=UTF-8" language="java" pageEncoding="UTF-8" %>
<html>
<head>
    <title>添加文章</title>
    <!-- 引入WangEditor的CSS -->
    <link href="https://unpkg.com/@wangeditor/editor@latest/dist/css/style.css" rel="stylesheet">
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: #f5f5f5;
        }
        h1 {
            color: #333;
            border-bottom: 1px solid #ddd;
            padding-bottom: 10px;
        }
        form {
            background-color: white;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #555;
        }
        input[type="text"], select {
            width: 100%;
            padding: 8px;
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .editor-container {
            margin-bottom: 15px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
    <script src="../js/easyAjax.js"></script>
    <script src="../js/tools.js"></script>
    <!-- 引入WangEditor的JS -->
    <script src="https://unpkg.com/@wangeditor/editor@latest/dist/index.js"></script>
</head>
<body>
<h1>添加文章</h1>
<form>
    <label for="title">标题:</label>
    <input type="text" id="title" name="title" required><br><br>

    <label for="category_1_select">一级分类:</label>
    <select id="category_1_select" onchange="updateCategory2()">
        <option value="">请选择一级分类</option>
    </select><br><br>

    <label for="category_2_select">二级分类:</label>
    <select id="category_2_select">
        <option value="">请选择二级分类</option>
    </select><br><br>

    <!-- 隐藏字段 -->
    <input type="hidden" id="category_1" name="category_1">
    <input type="hidden" id="category_2" name="category_2">

    <label for="content">内容:</label><br>
    <!-- 富文本编辑器容器 -->
    <div id="editor-container" class="editor-container"></div>
    <!-- 添加工具栏容器 -->
    <div id="toolbar-container"></div>
    <!-- 隐藏的textarea，用于表单提交 -->
    <textarea id="content" name="content" style="display:none;" required></textarea><br><br>

    <label for="status">状态:</label>
    <select id="status" name="status">
        <option value="0">草稿</option>
        <option value="1">发布</option>
    </select><br><br>

    <input type="button" onclick="addArticle()" value="添加文章">
</form>

<script>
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

    document.addEventListener('DOMContentLoaded', function() {
        initCategorySelectors();
    });

    function changeCategory1(id) {
        // 根据ID返回对应的一级分类名称
        const categoryNames = {
            1: "学部概况",
            2: "师资队伍",
            3: "教学工作",
            4: "研究生培养",
            5: "科学研究",
            6: "党建工作",
            7: "学生工作",
            8: "校友之家",
            9: "合作交流",
            10: "其他"
        };
        return categoryNames[id] || "未知分类";
    }

    // 初始化分类选择器
    function initCategorySelectors() {
        const category1Select = document.getElementById('category_1_select');
        const category2Select = document.getElementById('category_2_select');

        // 填充一级分类选项
        for (const key in categoryMap) {
            const option = document.createElement('option');
            option.value = key;
            option.textContent = changeCategory1(parseInt(key));
            category1Select.appendChild(option);
        }
    }

    // 更新二级分类选项
    function updateCategory2() {
        const category1Select = document.getElementById('category_1_select');
        const category2Select = document.getElementById('category_2_select');
        const selectedCategory1 = category1Select.value;

        // 清空二级分类选项
        category2Select.innerHTML = '<option value="">请选择二级分类</option>';

        // 更新隐藏字段
        document.getElementById('category_1').value = selectedCategory1;

        // 填充二级分类选项
        if (selectedCategory1 && categoryMap[selectedCategory1]) {
            for (const key in categoryMap[selectedCategory1]) {
                const option = document.createElement('option');
                option.value = key;
                option.textContent = categoryMap[selectedCategory1][key];
                category2Select.appendChild(option);
            }
        }
    }

    // 监听二级分类变化
    document.getElementById('category_2_select').addEventListener('change', function() {
        document.getElementById('category_2').value = this.value;
    });

    // 添加文章函数
    function addArticle(){
        simpleAJAX("POST","../article.action/add",{
            title: document.getElementById("title").value,
            category_1: document.getElementById("category_1").value,
            category_2: document.getElementById("category_2").value,
            content: document.getElementById("content").value,
            status: document.getElementById("status").value
        }).then(data=>{
            // 处理响应
            if(data==="添加成功"){
                alert("添加成功");
                window.location.href="main.jsp";
            }
            else{
                alert("添加失败");
            }
        }).catch(error => console.error(error));
    }

    // 初始化编辑器
    const { createEditor, createToolbar } = window.wangEditor;

    const editorConfig = {
        placeholder: '请输入文章内容...',
        onChange(editor) {
            // 编辑器内容变化时，同步到隐藏的textarea
            const html = editor.getHtml();
            document.getElementById('content').value = html;
        },
        MENU_CONF: {
            uploadImage: {
                server: '../uploadImage.action',
                fieldName: 'file',
                maxFileSize: 2 * 1024 * 1024,
                allowedFileTypes: ['image/*'],
                // 成功回调
                onSuccess(file, res) {
                    console.log('上传成功', file, res);
                },
                // 失败回调
                onError(file, err, res) {
                    console.error('上传失败', file, err, res);
                    alert('图片上传失败');
                },
                // 自定义插入图片逻辑
                customInsert(res, insertFn) {
                    // res 是上传接口返回的结果
                    if (res.code === 0) { // 假设 code=0 表示成功
                        // url 是图片网络地址
                        const url = res.data.url;
                        insertFn(url, '', ''); // 插入图片到编辑器
                    } else {
                        alert('上传出错: ' + res.message);
                    }
                }
            }
        }
    };

    const editor = createEditor({
        selector: '#editor-container',
        config: editorConfig,
        mode: 'default',
        html: ''
    });

    // 创建工具栏
    const toolbar = createToolbar({
        editor,
        selector: '#toolbar-container',
        mode: 'default'
    });

    // 表单提交前确保内容已同步
    document.querySelector('form').addEventListener('submit', function() {
        const html = editor.getHtml();
        document.getElementById('content').value = html;
    });
</script>
</body>
</html>
