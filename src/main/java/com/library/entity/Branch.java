package com.library.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "branches")
public class Branch {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 150)
    private String name;

    @Column(length = 300)
    private String addressLine;

    @Column(length = 100)
    private String city;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @OneToMany(mappedBy = "branch")
    private List<Shelf> shelves = new ArrayList<>();

    @OneToMany(mappedBy = "branch")
    private List<BookCopy> bookCopies = new ArrayList<>();

    @OneToMany(mappedBy = "branch")
    private List<StaffUser> staffUsers = new ArrayList<>();

    public Branch(String name, String addressLine, String city) {
        this.name = name;
        this.addressLine = addressLine;
        this.city = city;
    }

}
