package com.library.entity;

import jakarta.persistence.*;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

@Entity
@Getter
@Setter
@NoArgsConstructor
@Table(name = "membership_types")
public class MembershipType {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true, length = 100)
    private String name;

    @Column(nullable = false)
    private Integer maxActiveLoans;

    @Column(nullable = false)
    private Integer loanPeriodDays;

    @Column(nullable = false)
    private Integer reservationLimit = 3;

    @Column(nullable = false, precision = 10, scale = 2)
    private BigDecimal finePerDay = BigDecimal.ONE;

    @Column(nullable = false)
    private LocalDateTime createdAt = LocalDateTime.now();

    @OneToMany(mappedBy = "membershipType")
    private List<Member> members = new ArrayList<>();

    @PrePersist
    @PreUpdate
    public void validate() {
        if (maxActiveLoans == null || maxActiveLoans <= 0) {
            throw new IllegalStateException("maxActiveLoans must be > 0");
        }
        if (loanPeriodDays == null || loanPeriodDays <= 0) {
            throw new IllegalStateException("loanPeriodDays must be > 0");
        }
        if (reservationLimit == null || reservationLimit < 0) {
            throw new IllegalStateException("reservationLimit must be >= 0");
        }
        if (finePerDay == null || finePerDay.compareTo(BigDecimal.ZERO) < 0) {
            throw new IllegalStateException("finePerDay must be >= 0");
        }
    }
}
