package com.cms.model;

public class Course {
    private int id;
    private String courseName;
    private Integer teacherId;
    private String syllabusPath;

    public Course(int id, String courseName, Integer teacherId, String syllabusPath) {
        this.id = id;
        this.courseName = courseName;
        this.teacherId = teacherId;
        this.syllabusPath = syllabusPath;
    }
    public int getId() { return id; }
    public String getCourseName() { return courseName; }
    public Integer getTeacherId() { return teacherId; }
    public String getSyllabusPath() { return syllabusPath; }
}
