package com.lyj.mapper;

import com.lyj.pojo.Administrator;
import org.apache.ibatis.annotations.Param;
import org.apache.ibatis.annotations.ResultMap;
import org.apache.ibatis.annotations.Select;

public interface AdministratorMapper {

//    @Select("select * from administrator where username=#{username} and password=#{password}")
    //@ResultMap("administratorResultMap")
    Administrator login(@Param("username") String username, @Param("password") String password);
}