USE cyber_shield;

START TRANSACTION;

INSERT INTO users (user_id, full_name, email, phone) VALUES
    (1, 'Avery Chen', 'avery.chen@example.test', '+1-555-0101'),
    (2, 'Jordan Patel', 'jordan.patel@example.test', '+1-555-0102'),
    (3, 'Morgan Rivera', 'morgan.rivera@example.test', '+1-555-0103'),
    (4, 'Casey Brooks', 'casey.brooks@example.test', '+1-555-0104'),
    (5, 'Taylor Kim', 'taylor.kim@example.test', '+1-555-0105');

INSERT INTO investigators (
    investigator_id,
    full_name,
    email,
    badge_number,
    department
) VALUES
    (201, 'Riley Morgan', 'riley.morgan@example.test', 'CS-201', 'Digital Forensics'),
    (202, 'Samira Ali', 'samira.ali@example.test', 'CS-202', 'Financial Cybercrime'),
    (203, 'Noah Williams', 'noah.williams@example.test', 'CS-203', 'Identity Protection'),
    (204, 'Emerson Diaz', 'emerson.diaz@example.test', 'CS-204', 'Incident Response'),
    (205, 'Quinn Harper', 'quinn.harper@example.test', 'CS-205', 'Threat Intelligence');

INSERT INTO complaints (
    complaint_id,
    user_id,
    investigator_id,
    title,
    description,
    crime_type,
    status,
    incident_date,
    reported_at,
    resolved_at
) VALUES
    (1001, 1, 201, 'Unauthorized card transactions',
     'Several unrecognized card transactions were reported.',
     'Fraud', 'Resolved', '2025-01-08', '2025-01-10 09:15:00', '2025-01-18 14:00:00'),
    (1002, 2, 202, 'Marketplace payment scam',
     'A seller accepted payment and did not deliver the item.',
     'Fraud', 'In Progress', '2025-02-02', '2025-02-04 11:30:00', NULL),
    (1003, 1, 203, 'Suspicious account recovery request',
     'An unexpected password reset message was received.',
     'Identity Theft', 'Under Review', '2025-02-12', '2025-02-13 08:45:00', NULL),
    (1004, 3, NULL, 'Impersonation on social media',
     'A newly created profile is using the reporter name and photo.',
     'Cyberbullying', 'Submitted', '2025-03-01', '2025-03-03 13:20:00', NULL),
    (1005, 4, 201, 'Phishing email posing as a bank',
     'A fraudulent email requested online banking credentials.',
     'Phishing', 'Resolved', '2025-03-06', '2025-03-07 10:10:00', '2025-03-12 16:30:00'),
    (1006, 5, 202, 'Account takeover attempt',
     'Repeated login alerts followed by a temporary account lock.',
     'Hacking', 'Closed', '2025-04-11', '2025-04-12 15:00:00', '2025-04-21 12:00:00'),
    (1007, 2, 203, 'Misuse of personal information',
     'Personal details appeared in an account the reporter did not create.',
     'Identity Theft', 'Resolved', '2025-04-22', '2025-04-24 09:00:00', '2025-05-02 10:45:00'),
    (1008, 3, 204, 'Malware on personal laptop',
     'Unexpected encryption activity was found on a personal device.',
     'Hacking', 'In Progress', '2025-05-14', '2025-05-15 12:25:00', NULL),
    (1009, 4, NULL, 'Suspicious online purchase',
     'An unfamiliar purchase was made using a saved payment method.',
     'Fraud', 'Submitted', '2025-06-01', '2025-06-02 16:40:00', NULL),
    (1010, 5, 201, 'Fake delivery notification',
     'A text message linked to a counterfeit delivery tracking page.',
     'Phishing', 'Under Review', '2025-06-09', '2025-06-10 07:55:00', NULL),
    (1011, 1, 202, 'Unauthorized digital wallet transfer',
     'A wallet transfer was made without the account holder approval.',
     'Fraud', 'Resolved', '2025-07-03', '2025-07-04 10:30:00', '2025-07-11 17:15:00'),
    (1012, 3, 204, 'Repeated abusive messages',
     'The reporter received repeated abusive messages from an unknown account.',
     'Cyberbullying', 'Rejected', '2025-07-20', '2025-07-22 14:05:00', NULL);

INSERT INTO investigation_logs (
    log_id,
    complaint_id,
    investigator_id,
    action,
    details,
    logged_at
) VALUES
    (5001, 1001, 201, 'Case assigned', 'Initial review assigned to Digital Forensics.', '2025-01-10 10:00:00'),
    (5002, 1001, 201, 'Evidence reviewed', 'Transaction records were reviewed with the reporter.', '2025-01-14 13:30:00'),
    (5003, 1001, 201, 'Case resolved', 'Disputed transactions were referred to the payment provider.', '2025-01-18 14:00:00'),
    (5004, 1002, 202, 'Case assigned', 'Financial Cybercrime began reviewing payment details.', '2025-02-04 12:00:00'),
    (5005, 1002, 202, 'Information requested', 'Additional marketplace messages were requested.', '2025-02-06 09:20:00'),
    (5006, 1003, 203, 'Case assigned', 'Identity Protection is validating the account activity.', '2025-02-13 10:10:00'),
    (5007, 1004, NULL, 'Report received', 'Report is waiting for investigator assignment.', '2025-03-03 13:20:00'),
    (5008, 1005, 201, 'Case assigned', 'Phishing indicators were recorded for analysis.', '2025-03-07 11:00:00'),
    (5009, 1005, 201, 'Case resolved', 'The suspicious sender and link were documented.', '2025-03-12 16:30:00'),
    (5010, 1006, 202, 'Case resolved', 'Account access was restored and security guidance provided.', '2025-04-21 12:00:00'),
    (5011, 1007, 203, 'Evidence reviewed', 'Affected account records were validated.', '2025-04-29 15:15:00'),
    (5012, 1007, 203, 'Case resolved', 'The unauthorized account was reported to the service provider.', '2025-05-02 10:45:00'),
    (5013, 1008, 204, 'Case assigned', 'Incident Response began device triage.', '2025-05-15 14:00:00'),
    (5014, 1009, NULL, 'Report received', 'Report is waiting for investigator assignment.', '2025-06-02 16:40:00'),
    (5015, 1011, 202, 'Case resolved', 'The transaction was referred for provider follow-up.', '2025-07-11 17:15:00'),
    (5016, 1012, 204, 'Report reviewed', 'Available information did not meet the current reporting criteria.', '2025-07-24 11:30:00');

INSERT INTO feedback (
    feedback_id,
    complaint_id,
    user_id,
    rating,
    comment,
    submitted_at
) VALUES
    (7001, 1001, 1, 5, 'The updates were clear and timely.', '2025-01-20 09:00:00'),
    (7002, 1005, 4, 4, 'The report was handled professionally.', '2025-03-14 12:00:00'),
    (7003, 1006, 5, 3, 'The account was restored, but follow-up took time.', '2025-04-23 10:00:00'),
    (7004, 1007, 2, 5, 'I appreciated the practical guidance.', '2025-05-04 08:30:00'),
    (7005, 1011, 1, 4, 'The next steps were explained clearly.', '2025-07-13 16:20:00');

COMMIT;
