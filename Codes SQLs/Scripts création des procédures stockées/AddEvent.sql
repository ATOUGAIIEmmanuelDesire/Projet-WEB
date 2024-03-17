/*PROJET WEB
Promotion X2027
    GROUPE 05 :
    -ATOUGA II Emmanuel Désiré
    -JODOM CHOUDJA Karell Steve
    -ANDOH Sus-Shinley Mbaayi
    -FOTSO Emmanuel Jordan
    -TSAJIO Fils Logan
    -TIAM DJOFANG Rita Joyce Emmanuela*/

/* Activation de la base de données Cesi_BDE */
USE Cesi_BDE;

/*Création d'une procédure permettant d'ajouter une proposition d'évènement*/

DELIMITER //
CREATE PROCEDURE AddEventLike (
    IN p_id_Users INT,
    IN p_Name VARCHAR(255),
    IN p_Image VARCHAR(255),
    IN p_Description VARCHAR(255),
    IN p_begin_the DATETIME DEFAULT CURRENT_TIMESTAMP,
    IN p_time_events VARCHAR(225),
)
BEGIN
  INSERT INTO Events (id_Users, Name, Image, Description, begin_the, time_events, statut)
  VALUES (p_id_Users, p_Name, p_Image, p_Description, p_begin_the, p_time_events,0);
END //
DELIMITER ;