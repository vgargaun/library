package com.library.entity;

import com.library.entity.enums.BookCopyStatus;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "book_copies")
public class BookCopy {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "book_id")
    private Book book;

    @Column(nullable = false, unique = true, length = 50)
    private String copyCode;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "branch_id")
    private Branch branch;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "shelf_id")
    private Shelf shelf;

    private LocalDate acquisitionDate;

    @Column(precision = 10, scale = 2)
    private BigDecimal price;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private BookCopyStatus status = BookCopyStatus.AVAILABLE;

    @Column(length = 200)
    private String conditionNote;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @Column(nullable = false)
    private LocalDateTime updatedAt = LocalDateTime.now();

    @OneToMany(mappedBy = "copy")
    private List<Loan> loans = new ArrayList<>();

    @OneToMany(mappedBy = "copy")
    private List<BookInventoryAudit> audits = new ArrayList<>();

    @PrePersist
    @PreUpdate
    public void validate() {
        if (price != null && price.compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalStateException("price must be >= 0");
        }
        updatedAt = LocalDateTime.now();
    }
}
