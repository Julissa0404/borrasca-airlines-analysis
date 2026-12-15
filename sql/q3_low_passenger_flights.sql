-- June flights with 20 or fewer passengers
SELECT d.FODDate, f.FltNo, f.CodeOrig, f.CodeDest, d.FODPax
FROM Flight f JOIN FltOnDay d ON d.FlightID = f.FlightID
WHERE d.FODPax <= 20
ORDER BY d.FODDate, f.CodeOrig;
