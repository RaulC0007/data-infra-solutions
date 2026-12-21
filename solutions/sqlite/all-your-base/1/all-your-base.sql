UPDATE "all-your-base"
SET result = (
  SELECT CASE
    WHEN input_base < 2 THEN json_object('error', 'input base must be >= 2')
    WHEN output_base < 2 THEN json_object('error', 'output base must be >= 2')
    WHEN EXISTS (
      SELECT 1
      FROM json_each(digits)
      WHERE value < 0 OR value >= input_base
    ) THEN json_object('error', 'all digits must satisfy 0 <= d < input base')
    ELSE (
      WITH RECURSIVE
        parsed AS (
          SELECT CAST(key AS INTEGER) AS idx, CAST(value AS INTEGER) AS d
          FROM json_each(digits)
        ),
        total AS (
          SELECT COUNT(*) AS cnt FROM parsed
        ),
        base10 AS (
          SELECT COALESCE(
            SUM(CAST(d * ROUND(POWER(CAST(input_base AS REAL), cnt - 1 - idx)) AS INTEGER)),
            0
          ) AS val
          FROM parsed
          CROSS JOIN total
        ),
        to_base_out(q, r, step) AS (
          SELECT
            val / output_base,
            val % output_base,
            1
          FROM base10
          UNION ALL
          SELECT
            q / output_base,
            q % output_base,
            step + 1
          FROM to_base_out
          WHERE q > 0
        ),
        ordered_digits AS (
          SELECT r
          FROM to_base_out
          ORDER BY step DESC
        )
      SELECT json_object('digits', json_group_array(r))
      FROM ordered_digits
    )
  END
);
