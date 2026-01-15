function result = putar(X)

  [rows, cols] = size(X);

  if mod(rows, 2) ~= 0
    X = X(1:end-1, :);
    rows = rows - 1;
  end

  if mod(cols, 2) ~= 0
    X = X(:, 1:end-1);
    cols = cols - 1;
  end

  half_rows = rows/2;
  half_cols = cols/2;

  Q1 = X(1:half_rows, 1:half_cols);
  Q2 = X(1:half_rows, half_cols+1:cols);
  Q3 = X(half_rows+1:rows, 1:half_cols);
  Q4 = X(half_rows+1:rows, half_cols+1:cols);


  result = zeros(size(X));
  result(1:half_rows, half_cols+1:cols) = Q1;
  result(half_rows+1:rows, half_cols+1:cols) = Q2;
  result(half_rows+1:rows, 1:half_cols) = Q4;
  result(1:half_rows, 1:half_cols) = Q3;

  result = cast(result, class(X));
end
