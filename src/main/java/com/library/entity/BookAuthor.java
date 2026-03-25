package com.library.entity;

import jakarta.persistence.*;
import lombok.NoArgsConstructor;

@Entity
@NoArgsConstructor
@Table(name = "book_authors")
public class BookAuthor {
    @EmbeddedId
    private BookAuthorId id = new BookAuthorId();

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("bookId")
    @JoinColumn(name = "book_id")
    private Book book;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("authorId")
    @JoinColumn(name = "author_id")
    private Author author;

    @Column(nullable = false)
    private Integer authorOrder = 1;

    @Column(nullable = false, length = 50)
    private String role = "AUTHOR";

    public BookAuthor(Book book, Author author, Integer authorOrder, String role) {
        this.book = book;
        this.author = author;
        this.authorOrder = authorOrder;
        this.role = role;
    }

    @PrePersist
    @PreUpdate
    public void validate() {
        if (authorOrder == null || authorOrder <= 0) {
            throw new IllegalStateException("authorOrder must be greater than 0");
        }
    }

    public BookAuthorId getId() {
        return id;
    }

    public Book getBook() {
        return book;
    }

    public Author getAuthor() {
        return author;
    }

    public Integer getAuthorOrder() {
        return authorOrder;
    }

    public String getRole() {
        return role;
    }

    public void setBook(Book book) {
        this.book = book;
    }

    public void setAuthor(Author author) {
        this.author = author;
    }

    public void setAuthorOrder(Integer authorOrder) {
        this.authorOrder = authorOrder;
    }

    public void setRole(String role) {
        this.role = role;
    }
}
