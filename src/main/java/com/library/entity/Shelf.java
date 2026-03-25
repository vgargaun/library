package com.library.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "shelves",
        uniqueConstraints = @UniqueConstraint(columnNames = {"branch_id", "code"}))
public class Shelf {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "branch_id")
    private Branch branch;

    @Column(nullable = false, length = 50)
    private String code;

    @Column(length = 100)
    private String sectionName;

    private Integer floorNumber;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    public Shelf(Branch branch, String code, String sectionName, Integer floorNumber) {
        this.branch = branch;
        this.code = code;
        this.sectionName = sectionName;
        this.floorNumber = floorNumber;
    }
}
