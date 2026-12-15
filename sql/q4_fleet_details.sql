-- Every aircraft with manufacturer and type details
SELECT a.ACTailNumber, a.ACAcquireDate, m.MfrName, t.ACName, t.ACYSeats, t.CruiseSpeed
FROM Aircraft a
JOIN ACType t ON t.ACTypeID = a.ACTypeID
JOIN Manufacturer m ON m.MfrID = t.MfrID
ORDER BY a.ACTailNumber;
