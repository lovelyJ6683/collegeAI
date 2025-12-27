package com.lyj.service.impl;

import com.lyj.mapper.AdministratorMapper;
import com.lyj.pojo.Administrator;
import com.lyj.service.AdministratorService;
import com.lyj.util.SqlSessionFactoryUtils;
import org.apache.ibatis.session.SqlSession;
import org.apache.ibatis.session.SqlSessionFactory;

import java.util.List;

public class AdministratorServiceImpl implements AdministratorService {

    SqlSessionFactory factory= SqlSessionFactoryUtils.getSqlSessionFactory();



    @Override
    public Administrator login(String username, String password) {
        System.out.println("AdministratorServiceImpl.login()");
        System.out.println("username: " + username);
        System.out.println("password: " + password);
        SqlSession sqlSession= factory.openSession();
        AdministratorMapper mapper=sqlSession.getMapper(AdministratorMapper.class);
        Administrator administrator=mapper.login(username,password);
        sqlSession.close();
        return administrator;
    }

//    @Override
//    public Administrator login(String username, String password) {
//        System.out.println("AdministratorServiceImpl.login()");
//
//        if (username.equals("admin") && password.equals("password")){
//            return new Administrator(1L,"admin","password");
//        }
//        return null;
//    }

}
