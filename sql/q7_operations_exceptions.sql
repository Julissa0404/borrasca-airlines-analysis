-- Delayed or cancelled flights for the operations manager (June 26, 2015)
SELECT d.FODDate, f.FltNo, f.CodeOrig, f.CodeDest, d.ACTailNumber, d.FODStatus, d.FODPax
FROM Flight f JOIN FltOnDay d ON d.FlightID = f.FlightID
WHERE d.FODDate = '2015-06-26' AND d.FODStatus IN ('Delayed','Cancelled')
ORDER BY f.FltNo;
