package com.lyj.servlet;

import com.alibaba.fastjson.JSONObject;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

// 示例使用 Servlet 实现
@WebServlet("/uploadImage.action")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,  // 2MB
        maxFileSize = 1024 * 1024 * 10,       // 10MB
        maxRequestSize = 1024 * 1024 * 50     // 50MB
)
public class ImageUploadServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

    System.out.println("ImageUploadServlet.doPost()");

    // 设置响应类型
    response.setContentType("application/json;charset=utf-8");

    try {
        // 获取上传的文件
        Part filePart = request.getPart("file"); // 与前端fieldName一致

        // 验证文件类型和大小
        String fileName = getFileName(filePart);
        if (!isImageFile(fileName)) {
            sendErrorResponse(response, "不支持的文件类型");
            return;
        }

        // 生成唯一文件名
        String uniqueFileName = generateUniqueFileName(fileName);

        System.out.println("uniqueFileName: " + uniqueFileName);

        // 保存文件到指定目录
        // 改为使用Web应用内部路径
        String uploadPath = "D:/java_work/ideal-java/idea_program/College_AI/src/main/webapp/imageUploads";


        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdirs();
        }

        filePart.write(uploadPath + File.separator + uniqueFileName);

        // 返回成功响应 - 构建正确的Web访问URL
        // 返回成功响应 - 构建正确的Web访问URL
        String contextPath = request.getContextPath();
        String imageUrl = contextPath + "/image-service/" + uniqueFileName;
        System.out.println("imageUrl: " + imageUrl);
        sendSuccessResponse(response, imageUrl);


    } catch (Exception e) {
        sendErrorResponse(response, "上传失败: " + e.getMessage());
    }
}

    private String getFileName(Part part) {
        String contentDisposition = part.getHeader("content-disposition");
        String[] tokens = contentDisposition.split(";");
        for (String token : tokens) {
            if (token.trim().startsWith("filename")) {
                return token.substring(token.indexOf('=') + 1).trim()
                        .replace("\"", "");
            }
        }
        return "";
    }

    private boolean isImageFile(String fileName) {
        String ext = fileName.substring(fileName.lastIndexOf(".") + 1).toLowerCase();
        return ext.equals("jpg") || ext.equals("jpeg") || ext.equals("png") || ext.equals("gif");
    }

    private String generateUniqueFileName(String originalFileName) {
        String ext = originalFileName.substring(originalFileName.lastIndexOf("."));
        return System.currentTimeMillis() + "_" + UUID.randomUUID().toString().substring(0, 8) + ext;
    }

    private void sendSuccessResponse(HttpServletResponse response, String imageUrl) throws IOException {
        JSONObject result = new JSONObject();
        JSONObject data = new JSONObject();

        result.put("code", 0);
        result.put("message", "success");
        data.put("url", imageUrl);
        result.put("data", data);

        response.getWriter().print(result.toJSONString());
    }

    private void sendErrorResponse(HttpServletResponse response, String message) throws IOException {
        JSONObject result = new JSONObject();
        result.put("code", 1);
        result.put("message", message);
        response.getWriter().print(result.toJSONString());
    }
}
