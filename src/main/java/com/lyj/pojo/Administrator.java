package com.lyj.pojo;


public class Administrator {

    private Long id;

    private String username;

    private String password;

    public Administrator() {
    }

    public Administrator(Long id, String username, String password) {
        this.id = id;
        this.username = username;
        this.password = password;
    }

    public Administrator(String username, String password) {
        this.username = username;
        this.password = password;
    }

    public Long getId() {
        return id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }



}
