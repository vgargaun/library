package com.library.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "books")
public class Book {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 20)
    private String isbn;

    @Column(nullable = false, length = 300)
    private String title;

    @Column(length = 300)
    private String subtitle;

    @Column(columnDefinition = "TEXT")
    private String description;

    private LocalDate publicationDate;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "publisher_id")
    private Publisher publisher;

    @Column(nullable = false, length = 10)
    private String languageCode = "en";

    private Integer pageCount;

    private Integer edition;

    private Integer minAge;

    private Integer maxAge;

    @Column(nullable = false)
    private Boolean isDeleted = false;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @Column(nullable = false)
    private LocalDateTime updatedAt = LocalDateTime.now();

    @OneToMany(mappedBy = "book", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<BookAuthor> bookAuthors = new ArrayList<>();

    @OneToMany(mappedBy = "book", cascade = CascadeType.ALL, orphanRemoval = true)
    private List<BookCategory> bookCategories = new ArrayList<>();

    @OneToMany(mappedBy = "book")
    private List<BookCopy> copies = new ArrayList<>();

    @OneToMany(mappedBy = "book")
    private List<Reservation> reservations = new ArrayList<>();

    @PrePersist
    public void onCreate() {
        this.createdAt = LocalDateTime.now();
        this.updatedAt = LocalDateTime.now();
        validateFields();
    }

    @PreUpdate
    public void onUpdate() {
        this.updatedAt = LocalDateTime.now();
        validateFields();
    }

    public void validateFields() {
        if (pageCount != null && pageCount <= 0) {
            throw new IllegalStateException("pageCount must be greater than 0");
        }
        if (edition != null && edition <= 0) {
            throw new IllegalStateException("edition must be greater than 0");
        }
        if (minAge != null && minAge < 0) {
            throw new IllegalStateException("minAge must be >= 0");
        }
        if (maxAge != null && maxAge < 0) {
            throw new IllegalStateException("maxAge must be >= 0");
        }
        if (minAge != null && maxAge != null && maxAge < minAge) {
            throw new IllegalStateException("maxAge cannot be lower than minAge");
        }
    }
}
