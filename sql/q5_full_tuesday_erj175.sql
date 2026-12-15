-- Full ERJ-175 flights on Tuesdays, June 2015 (78 seats)
SELECT d.FODDate, f.FltNo, f.CodeOrig, f.CodeDest, d.FODPax
FROM Flight f
JOIN FltOnDay d ON d.FlightID = f.FlightID
JOIN ACType t ON t.ACTypeID = f.ACTypeID
WHERE t.ACName = 'ERJ-175' AND d.FODDow = 'Tu' AND d.FODPax = 78
ORDER BY d.FODDate, f.CodeOrig;
