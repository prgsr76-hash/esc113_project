function x = gaussElimination(A,b)
n = length(b);
x = zeros(n,1);

for k = 1:n-1
    % Partial Pivoting
  Amax = k;
  for i = k+1 : n
      if abs(A(i,k)) > abs(Amax)
          Amax = i;
      end
  end
  
  if Amax ~= k
      old_pivot = A(k,:);
      old_b = b(k);
      A(k,:) = A(Amax,:);
      b(k) = b(Amax);
      A(Amax,:) = old_pivot;
      b(Amax) = old_b;
  end

%Forward Elimination
  for i =k+1:n
      m = A(i,k)/A(k,k);
      for j = k+1 : n
          A(i,j) = A(i,j) - m*A(k,j);
      end
      b(i) = b(i)-m*b(k);
  end

  %Backward Substitution
  x(n) = b(n)/A(n,n);
  
  for j = n-1:-1:1
      s(j) = b(j);
      for i = k+1:n
          s(j) = s(j)-A(j,i);
      end
      x(j) = s(j)/A(j,j);
  end


end