package com.library.entity;

import com.library.entity.enums.LoanStatus;
import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.time.LocalDateTime;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "loans")
public class Loan {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "copy_id")
    private BookCopy copy;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "member_id")
    private Member member;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "issued_by")
    private StaffUser issuedBy;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "returned_to")
    private StaffUser returnedTo;

    @Column(nullable = false)
    private LocalDateTime loanDate = LocalDateTime.now();

    @Column(nullable = false)
    private LocalDateTime dueDate;

    private LocalDateTime returnDate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 30)
    private LoanStatus status = LoanStatus.ACTIVE;

    @Column(nullable = false)
    private Integer renewalCount = 0;

    @Column(length = 300)
    private String notes;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @OneToOne(mappedBy = "loan")
    private Fine fine;

    @PrePersist
    @PreUpdate
    public void validate() {
        if (dueDate == null || dueDate.isBefore(loanDate)) {
            throw new IllegalStateException("dueDate must be after or equal to loanDate");
        }
        if (returnDate != null && returnDate.isBefore(loanDate)) {
            throw new IllegalStateException("returnDate cannot be before loanDate");
        }
        if (renewalCount == null || renewalCount < 0) {
            throw new IllegalStateException("renewalCount must be >= 0");
        }
    }
}
