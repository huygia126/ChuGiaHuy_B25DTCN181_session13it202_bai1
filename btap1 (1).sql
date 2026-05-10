-- phần A
-- câu lệnh UPDATE để tái hiện lỗi
UPDATE Appointments
SET appointment_date = '2025-01-10 08:00:00'
WHERE appointment_id = 104;

/*Giải thích lỗi
OLD.appointment_date là ngày khám cũ đang tồn tại trước khi UPDATE.
NEW.appointment_date là ngày khám mới mà người dùng vừa nhập vào sau khi UPDATE.*/

-- phần B
DROP TRIGGER IF EXISTS PreventPastAppointments;
DELIMITER $$

CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF NEW.appointment_date < NOW() THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Appointment date must be in the future';
    END IF;
END$$

DELIMITER ;
