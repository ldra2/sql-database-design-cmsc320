-- Adding a Price column to track the cost of each game
ALTER TABLE Game ADD Price NUMBER(10, 2) DEFAULT 0.00;

-- Updating prices for the existing titles
UPDATE Game SET Price = 19.99 WHERE GameID = 1; -- Hippo Tower Defense
UPDATE Game SET Price = 24.50 WHERE GameID = 2; -- Zoo Manager
UPDATE Game SET Price = 9.99  WHERE GameID = 3; -- Blueberry Rush
UPDATE Game SET Price = 4.99  WHERE GameID = 4; -- Snake Arena

-- Final check to see the game portfolio with pricing
SELECT GameID, GameTitle, Genre, Price, DeveloperName FROM Game;

-- Save final changes
COMMIT;