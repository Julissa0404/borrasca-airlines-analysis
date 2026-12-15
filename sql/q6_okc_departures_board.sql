-- OKC morning departures, June 26, 2015
SELECT f.FltNo, a.CityLongName, f.FltDepTime, t.ACName
FROM Flight f
JOIN FltOnDay d ON d.FlightID = f.FlightID
JOIN Airport a ON a.IATACode = f.CodeDest
JOIN ACType t ON t.ACTypeID = f.ACTypeID
WHERE f.CodeOrig = 'OKC' AND d.FODDate = '2015-06-26' AND f.FltDepTime < '12:00'
ORDER BY f.FltDepTime;
