-- Creates one demo account per role for the CGMS login page.
-- Run on the CGMS database that the live site uses. Safe to run again: existing IDs are skipped.
SET XACT_ABORT ON;
BEGIN TRANSACTION;

DECLARE @dept INT = (SELECT TOP 1 ID FROM DepartmentMaster ORDER BY ID);

INSERT INTO Login (Name, Email, UserID, Password, RoleID, Status, Department)
SELECT v.Name, v.Email, v.UserID, 'Demo@123', v.RoleID, '1', @dept
FROM (VALUES
    ('Demo Student',        'demo.student@example.com',   'demo_student',   3),
    ('Demo GRO',            'demo.gro@example.com',       'demo_gro',       2),
    ('Demo HOD',            'demo.hod@example.com',       'demo_hod',       9),
    ('Demo Vice Principal', 'demo.vp@example.com',        'demo_vp',        7),
    ('Demo Principal',      'demo.principal@example.com', 'demo_principal', 6),
    ('Demo ICC',            'demo.icc@example.com',       'demo_icc',       8)
) AS v (Name, Email, UserID, RoleID)
WHERE NOT EXISTS (SELECT 1 FROM Login l WHERE l.UserID = v.UserID);

COMMIT;

SELECT Name, UserID, RoleID, Status, Department FROM Login WHERE UserID LIKE 'demo[_]%';
