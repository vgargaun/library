-- =========================================================
-- 1. PUBLISHERS
-- =========================================================
INSERT INTO publishers (id, name, country, created_at) VALUES
                                                           (1, 'Penguin Random House', 'USA', CURRENT_TIMESTAMP),
                                                           (2, 'HarperCollins', 'USA', CURRENT_TIMESTAMP),
                                                           (3, 'Oxford University Press', 'UK', CURRENT_TIMESTAMP),
                                                           (4, 'Humanitas', 'Romania', CURRENT_TIMESTAMP),
                                                           (5, 'Cartier', 'Moldova', CURRENT_TIMESTAMP);

-- =========================================================
-- 2. AUTHORS
-- =========================================================
INSERT INTO authors (id, first_name, last_name, birth_date, death_date, country, created_at) VALUES
                                                                                                 (1, 'George', 'Orwell', '1903-06-25', '1950-01-21', 'United Kingdom', CURRENT_TIMESTAMP),
                                                                                                 (2, 'J.K.', 'Rowling', '1965-07-31', NULL, 'United Kingdom', CURRENT_TIMESTAMP),
                                                                                                 (3, 'Yuval Noah', 'Harari', '1976-02-24', NULL, 'Israel', CURRENT_TIMESTAMP),
                                                                                                 (4, 'Ion', 'Creanga', '1837-03-01', '1889-12-31', 'Romania', CURRENT_TIMESTAMP),
                                                                                                 (5, 'Mihai', 'Eminescu', '1850-01-15', '1889-06-15', 'Romania', CURRENT_TIMESTAMP),
                                                                                                 (6, 'Robert', 'Martin', '1952-12-05', NULL, 'USA', CURRENT_TIMESTAMP),
                                                                                                 (7, 'Joshua', 'Bloch', '1961-08-28', NULL, 'USA', CURRENT_TIMESTAMP),
                                                                                                 (8, 'Martin', 'Fowler', '1963-12-18', NULL, 'UK', CURRENT_TIMESTAMP);

-- =========================================================
-- 3. CATEGORIES
-- =========================================================
INSERT INTO categories (id, name, parent_category_id, created_at) VALUES
                                                                      (1, 'Fiction', NULL, CURRENT_TIMESTAMP),
                                                                      (2, 'Fantasy', 1, CURRENT_TIMESTAMP),
                                                                      (3, 'Science Fiction', 1, CURRENT_TIMESTAMP),
                                                                      (4, 'Programming', NULL, CURRENT_TIMESTAMP),
                                                                      (5, 'Software Engineering', 4, CURRENT_TIMESTAMP),
                                                                      (6, 'History', NULL, CURRENT_TIMESTAMP),
                                                                      (7, 'Children', NULL, CURRENT_TIMESTAMP),
                                                                      (8, 'Poetry', NULL, CURRENT_TIMESTAMP),
                                                                      (9, 'Politics', NULL, CURRENT_TIMESTAMP);

-- =========================================================
-- 4. BRANCHES
-- =========================================================
INSERT INTO branches (id, name, address_line, city, created_at) VALUES
                                                                    (1, 'Central Library', '31 Stefan cel Mare Blvd', 'Chisinau', CURRENT_TIMESTAMP),
                                                                    (2, 'Riscani Branch', '12 Kiev Street', 'Chisinau', CURRENT_TIMESTAMP),
                                                                    (3, 'Botanica Branch', '8 Decebal Blvd', 'Chisinau', CURRENT_TIMESTAMP);

-- =========================================================
-- 5. SHELVES
-- =========================================================
INSERT INTO shelves (id, branch_id, code, section_name, floor_number, created_at) VALUES
                                                                                      (1, 1, 'A-101', 'Fiction Hall', 1, CURRENT_TIMESTAMP),
                                                                                      (2, 1, 'A-102', 'Fantasy Hall', 1, CURRENT_TIMESTAMP),
                                                                                      (3, 1, 'B-201', 'Programming Hall', 2, CURRENT_TIMESTAMP),
                                                                                      (4, 2, 'C-101', 'Children Hall', 1, CURRENT_TIMESTAMP),
                                                                                      (5, 2, 'C-102', 'Poetry Hall', 1, CURRENT_TIMESTAMP),
                                                                                      (6, 3, 'D-101', 'History Hall', 1, CURRENT_TIMESTAMP);

-- =========================================================
-- 6. MEMBERSHIP TYPES
-- =========================================================
INSERT INTO membership_types (id, name, max_active_loans, loan_period_days, reservation_limit, fine_per_day, created_at) VALUES
                                                                                                                             (1, 'STANDARD', 3, 14, 2, 2.50, CURRENT_TIMESTAMP),
                                                                                                                             (2, 'PREMIUM', 7, 30, 5, 1.00, CURRENT_TIMESTAMP),
                                                                                                                             (3, 'STUDENT', 5, 21, 3, 1.50, CURRENT_TIMESTAMP);

-- =========================================================
-- 7. STAFF USERS
-- =========================================================
INSERT INTO staff_users (id, username, full_name, email, role, branch_id, is_active, created_at) VALUES
                                                                                                     (1, 'librarian1', 'Ana Popescu', 'ana.popescu@library.md', 'LIBRARIAN', 1, TRUE, CURRENT_TIMESTAMP),
                                                                                                     (2, 'manager1', 'Victor Rusu', 'victor.rusu@library.md', 'MANAGER', 1, TRUE, CURRENT_TIMESTAMP),
                                                                                                     (3, 'librarian2', 'Maria Ionescu', 'maria.ionescu@library.md', 'LIBRARIAN', 2, TRUE, CURRENT_TIMESTAMP),
                                                                                                     (4, 'admin1', 'Dan Petrescu', 'dan.petrescu@library.md', 'ADMIN', 1, TRUE, CURRENT_TIMESTAMP);

-- =========================================================
-- 8. BOOKS
-- =========================================================
INSERT INTO books (
    id, isbn, title, subtitle, description, publication_date, publisher_id,
    language_code, page_count, edition, min_age, max_age,
    created_at, updated_at, is_deleted
) VALUES
      (1, '9780451524935', '1984', NULL, 'Classic dystopian novel.', '1949-06-08', 1,
       'en', 328, 1, 16, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (2, '9780747532743', 'Harry Potter and the Philosopher''s Stone', NULL, 'Fantasy novel for young readers.', '1997-06-26', 2,
       'en', 223, 1, 10, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (3, '9780062316097', 'Sapiens', 'A Brief History of Humankind', 'History of humankind.', '2011-01-01', 2,
       'en', 443, 1, 16, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (4, '9789731248400', 'Amintiri din copilarie', NULL, 'Romanian classic for children and adults.', '1892-01-01', 4,
       'ro', 180, 1, 8, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (5, '9789734600007', 'Poezii', NULL, 'Selected poems.', '1883-01-01', 4,
       'ro', 250, 2, 12, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (6, '9780132350884', 'Clean Code', 'A Handbook of Agile Software Craftsmanship', 'Programming best practices.', '2008-08-01', 3,
       'en', 464, 1, 16, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (7, '9780134685991', 'Effective Java', 'Programming Language Guide', 'Best practices for Java.', '2018-01-06', 3,
       'en', 416, 3, 16, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (8, '9780201485677', 'Refactoring', 'Improving the Design of Existing Code', 'Refactoring techniques.', '1999-07-08', 3,
       'en', 431, 1, 16, NULL, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE);

-- =========================================================
-- 9. BOOK_AUTHORS
-- =========================================================
INSERT INTO book_authors (book_id, author_id, author_order, role) VALUES
                                                                      (1, 1, 1, 'AUTHOR'),
                                                                      (2, 2, 1, 'AUTHOR'),
                                                                      (3, 3, 1, 'AUTHOR'),
                                                                      (4, 4, 1, 'AUTHOR'),
                                                                      (5, 5, 1, 'AUTHOR'),
                                                                      (6, 6, 1, 'AUTHOR'),
                                                                      (7, 7, 1, 'AUTHOR'),
                                                                      (8, 8, 1, 'AUTHOR');

-- =========================================================
-- 10. BOOK_CATEGORIES
-- =========================================================
INSERT INTO book_categories (book_id, category_id) VALUES
                                                       (1, 1),
                                                       (1, 9),
                                                       (2, 2),
                                                       (2, 7),
                                                       (3, 6),
                                                       (4, 7),
                                                       (5, 8),
                                                       (6, 4),
                                                       (6, 5),
                                                       (7, 4),
                                                       (7, 5),
                                                       (8, 4),
                                                       (8, 5);

-- =========================================================
-- 11. BOOK_COPIES
-- =========================================================
INSERT INTO book_copies (
    id, book_id, copy_code, branch_id, shelf_id,
    acquisition_date, price, status, condition_note,
    created_at, updated_at
) VALUES
      (1, 1, 'CP-1984-001', 1, 1, '2023-01-10', 180.00, 'AVAILABLE', 'Good condition', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (2, 1, 'CP-1984-002', 2, 1, '2023-02-15', 180.00, 'LOANED', 'Slightly worn', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (3, 2, 'CP-HP1-001', 1, 2, '2023-03-01', 220.00, 'LOANED', 'Good', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (4, 2, 'CP-HP1-002', 2, 4, '2023-03-10', 220.00, 'AVAILABLE', 'New', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (5, 3, 'CP-SAP-001', 3, 6, '2023-04-05', 250.00, 'AVAILABLE', 'Good', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (6, 4, 'CP-AMI-001', 2, 4, '2023-05-12', 120.00, 'RESERVED', 'Good', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (7, 5, 'CP-POE-001', 2, 5, '2023-06-20', 110.00, 'AVAILABLE', 'Old but fine', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (8, 6, 'CP-CC-001', 1, 3, '2023-07-01', 300.00, 'LOANED', 'Good', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (9, 7, 'CP-EJ-001', 1, 3, '2023-07-10', 320.00, 'AVAILABLE', 'New', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (10, 8, 'CP-REF-001', 1, 3, '2023-07-15', 310.00, 'DAMAGED', 'Cover damaged', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (11, 3, 'CP-SAP-002', 1, 6, '2023-08-01', 250.00, 'LOST', 'Missing', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP),
      (12, 6, 'CP-CC-002', 3, 6, '2023-09-01', 300.00, 'MAINTENANCE', 'Needs rebinding', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP);

-- =========================================================
-- 12. MEMBERS
-- =========================================================
INSERT INTO members (
    id, membership_number, first_name, last_name, email, phone,
    date_of_birth, membership_type_id, status, registration_date,
    membership_expiry_date, created_at, updated_at, is_deleted
) VALUES
      (1, 'MBR-0001', 'Ion', 'Munteanu', 'ion.munteanu@mail.com', '069000001',
       '1998-05-10', 1, 'ACTIVE', '2024-01-15', '2026-01-15', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (2, 'MBR-0002', 'Elena', 'Rusu', 'elena.rusu@mail.com', '069000002',
       '2001-08-21', 3, 'ACTIVE', '2024-02-01', '2026-02-01', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (3, 'MBR-0003', 'Victor', 'Sandu', 'victor.sandu@mail.com', '069000003',
       '1987-11-30', 2, 'SUSPENDED', '2023-09-10', '2025-09-10', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (4, 'MBR-0004', 'Maria', 'Lungu', 'maria.lungu@mail.com', '069000004',
       '1995-03-12', 1, 'BLOCKED', '2024-03-03', '2026-03-03', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (5, 'MBR-0005', 'Sergiu', 'Ceban', 'sergiu.ceban@mail.com', '069000005',
       '2003-07-18', 3, 'EXPIRED', '2023-01-10', '2024-01-10', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE),

      (6, 'MBR-0006', 'Ana', 'Dragomir', 'ana.dragomir@mail.com', '069000006',
       '1999-12-02', 2, 'ACTIVE', '2024-06-10', '2026-06-10', CURRENT_TIMESTAMP, CURRENT_TIMESTAMP, FALSE);

-- =========================================================
-- 13. LOANS
-- =========================================================
INSERT INTO loans (
    id, copy_id, member_id, issued_by, returned_to,
    loan_date, due_date, return_date, status, renewal_count, notes, created_at
) VALUES
      (1, 2, 1, 1, NULL,
       CURRENT_TIMESTAMP - INTERVAL '10 days',
       CURRENT_TIMESTAMP + INTERVAL '4 days',
       NULL,
       'ACTIVE', 0, 'Active loan for 1984', CURRENT_TIMESTAMP),

      (2, 3, 2, 1, NULL,
       CURRENT_TIMESTAMP - INTERVAL '20 days',
       CURRENT_TIMESTAMP - INTERVAL '5 days',
       NULL,
       'OVERDUE', 1, 'Harry Potter overdue', CURRENT_TIMESTAMP),

      (3, 8, 6, 2, NULL,
       CURRENT_TIMESTAMP - INTERVAL '3 days',
       CURRENT_TIMESTAMP + INTERVAL '27 days',
       NULL,
       'ACTIVE', 0, 'Clean Code active loan', CURRENT_TIMESTAMP),

      (4, 1, 3, 3, 3,
       CURRENT_TIMESTAMP - INTERVAL '40 days',
       CURRENT_TIMESTAMP - INTERVAL '25 days',
       CURRENT_TIMESTAMP - INTERVAL '20 days',
       'RETURNED', 0, 'Returned on time', CURRENT_TIMESTAMP),

      (5, 5, 1, 1, 1,
       CURRENT_TIMESTAMP - INTERVAL '50 days',
       CURRENT_TIMESTAMP - INTERVAL '30 days',
       CURRENT_TIMESTAMP - INTERVAL '10 days',
       'RETURNED', 2, 'Returned late', CURRENT_TIMESTAMP);

-- =========================================================
-- 14. RESERVATIONS
-- =========================================================
INSERT INTO reservations (
    id, book_id, member_id, reservation_date, expiry_date,
    status, priority_number, fulfilled_copy_id, created_at
) VALUES
      (1, 4, 2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '3 days',
       'READY', 1, 6, CURRENT_TIMESTAMP),

      (2, 2, 1, CURRENT_TIMESTAMP - INTERVAL '1 day', NULL,
       'WAITING', 1, NULL, CURRENT_TIMESTAMP),

      (3, 6, 2, CURRENT_TIMESTAMP - INTERVAL '3 days', NULL,
       'WAITING', 1, NULL, CURRENT_TIMESTAMP),

      (4, 3, 6, CURRENT_TIMESTAMP - INTERVAL '7 days', CURRENT_TIMESTAMP - INTERVAL '1 day',
       'EXPIRED', 1, NULL, CURRENT_TIMESTAMP),

      (5, 1, 3, CURRENT_TIMESTAMP - INTERVAL '4 days', NULL,
       'CANCELLED', 1, NULL, CURRENT_TIMESTAMP);

-- =========================================================
-- 15. FINES
-- =========================================================
INSERT INTO fines (
    id, loan_id, member_id, amount, reason,
    issued_at, paid_at, status, created_at
) VALUES
      (1, 2, 2, 12.50, 'Overdue return',
       CURRENT_TIMESTAMP - INTERVAL '2 days', NULL, 'UNPAID', CURRENT_TIMESTAMP),

      (2, 5, 1, 20.00, 'Late return',
       CURRENT_TIMESTAMP - INTERVAL '9 days', CURRENT_TIMESTAMP - INTERVAL '5 days', 'PAID', CURRENT_TIMESTAMP);

-- =========================================================
-- 16. BOOK INVENTORY AUDIT
-- =========================================================
INSERT INTO book_inventory_audit (
    id, copy_id, old_status, new_status, changed_by, changed_at, note
) VALUES
      (1, 2, 'AVAILABLE', 'LOANED', 1, CURRENT_TIMESTAMP - INTERVAL '10 days', 'Loan issued to member 1'),
      (2, 3, 'AVAILABLE', 'LOANED', 1, CURRENT_TIMESTAMP - INTERVAL '20 days', 'Loan issued to member 2'),
      (3, 6, 'AVAILABLE', 'RESERVED', 3, CURRENT_TIMESTAMP - INTERVAL '2 days', 'Reserved for member 2'),
      (4, 10, 'AVAILABLE', 'DAMAGED', 2, CURRENT_TIMESTAMP - INTERVAL '1 day', 'Book returned damaged'),
      (5, 11, 'AVAILABLE', 'LOST', 4, CURRENT_TIMESTAMP - INTERVAL '15 days', 'Inventory missing'),
      (6, 12, 'AVAILABLE', 'MAINTENANCE', 2, CURRENT_TIMESTAMP - INTERVAL '6 days', 'Sent for repair');