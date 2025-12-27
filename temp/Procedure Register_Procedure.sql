-- ================================================
-- Template generated from Template Explorer using:
-- Create Procedure (New Menu).SQL
--
-- Use the Specify Values for Template Parameters 
-- command (Ctrl-Shift-M) to fill in the parameter 
CREATE or ALTER PROCEDURE Register_Procedure
@Username nvarchar(200),
@Password nvarchar(200)

AS
BEGIN

Insert into Users(Username, Password, Roleid)
Values(@Username, @Password, 2)

Insert into register(Username, Password)
Values(@Username, @Password)

END
GO
