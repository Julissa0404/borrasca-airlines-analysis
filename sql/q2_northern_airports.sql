-- Airports above 40 degrees north
SELECT IATACode, CityShortName, AirportTurnaround FROM Airport WHERE AirportLat > 40 ORDER BY CityShortName;
