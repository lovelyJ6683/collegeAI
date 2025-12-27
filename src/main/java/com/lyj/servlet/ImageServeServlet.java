package com.lyj.servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;

@WebServlet("/image-service/*")
public class ImageServeServlet extends HttpServlet {
    private String imageStoragePath = "D:/java_work/ideal-java/idea_program/College_AI/src/main/webapp/imageUploads"; // 与上传路径一致

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String filename = request.getPathInfo().substring(1); // 移除开头的 "/"
        File imageFile = new File(imageStoragePath, filename);

        if (imageFile.exists() && imageFile.isFile()) {
            response.setContentType(getServletContext().getMimeType(filename));
            Files.copy(imageFile.toPath(), response.getOutputStream());
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }
}
