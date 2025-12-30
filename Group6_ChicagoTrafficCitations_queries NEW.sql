/* queries */
-- View 1: ticket_details
CREATE OR REPLACE VIEW ticket_details AS
SELECT 
  ticket.ticket_number,
  officer.officer,
  violation.violation_description,
  ticket.issue_date
FROM ticket
INNER JOIN officer ON ticket.officer_id = officer.officer_id
INNER JOIN violation ON ticket.violation_id = violation.violation_id;

-- View 2: payment_summary
CREATE OR REPLACE VIEW payment_summary AS
SELECT 
  payment.payment_id,
  payment.fine_level,
  payment.total_payments,
  payment.current_amount_due,
  (payment.total_payments - payment.current_amount_due) AS paid_amount
FROM payment;

-- View 3: tickets_with_hearing
CREATE OR REPLACE VIEW tickets_with_hearing AS
SELECT 
  ticket.ticket_number,
  hearing.hearing_reason,
  hearing.hearing_disposition
FROM ticket
INNER JOIN hearing ON ticket.hearing_id = hearing.hearing_id;

-- View 4: officer_violations
CREATE OR REPLACE VIEW officer_violations AS
SELECT 
  officer_has_violation.officer_id,
  officer.officer AS unit_badge,
  COUNT(officer_has_violation.violation_id) AS total_violations
FROM officer_has_violation
INNER JOIN officer ON officer_has_violation.officer_id = officer.officer_id
GROUP BY officer_has_violation.officer_id;

-- View 5: ticket_locations
CREATE OR REPLACE VIEW ticket_locations AS
SELECT 
  ticket.ticket_number,
  location.violation_location,
  unit.unit_type
FROM ticket
INNER JOIN location ON ticket.location_id = location.location_id
INNER JOIN officer ON ticket.officer_id = officer.officer_id
INNER JOIN unit ON officer.unit_id = unit.unit_id;

-- VIew 6: tickets above the average fine
CREATE OR REPLACE VIEW tickets_above_avg_fine AS
SELECT 
  ticket.ticket_number,
  payment.fine_level,
  payment.current_amount_due
FROM ticket
INNER JOIN payment ON ticket.payment_id = payment.payment_id
WHERE payment.fine_level > (
  SELECT AVG(fine_level) FROM payment
);
