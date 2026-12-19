UPDATE "atbash-cipher"
SET result = (
  WITH RECURSIVE chars(pos, ch) AS (
    SELECT 1, SUBSTR(phrase, 1, 1)
    WHERE LENGTH(phrase) >= 1
    UNION ALL
    SELECT pos + 1, SUBSTR(phrase, pos + 1, 1)
    FROM chars
    WHERE pos < LENGTH(phrase)
  ),
  mapped AS (
    SELECT
      pos,
      CASE
        WHEN LOWER(ch) BETWEEN 'a' AND 'z'
          THEN CHAR(219 - UNICODE(LOWER(ch)))
        WHEN ch BETWEEN '0' AND '9'
          THEN ch
        ELSE NULL
      END AS out_ch
    FROM chars
  ),
  filtered AS (
    SELECT
      out_ch,
      ROW_NUMBER() OVER (ORDER BY pos) AS seq
    FROM mapped
    WHERE out_ch IS NOT NULL
  ),
  encoded_groups AS (
    SELECT
      (seq - 1) / 5 AS grp,
      GROUP_CONCAT(out_ch, '') AS block
    FROM filtered
    GROUP BY (seq - 1) / 5
    ORDER BY grp
  )
  SELECT CASE
    WHEN property = 'encode' THEN COALESCE(
      (SELECT GROUP_CONCAT(block, ' ') FROM encoded_groups),
      ''
    )
    WHEN property = 'decode' THEN COALESCE(
      (SELECT GROUP_CONCAT(out_ch, '') FROM filtered ORDER BY seq),
      ''
    )
  END
);
