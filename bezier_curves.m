clc;
clear;
close all;

Mb = [-1,  3, -3,  1;
       3, -6,  3,  0;
      -3,  3,  0,  0;
       1,  0,  0,  0];

% First half of the curve
p1 = [3, 0];
p2 = [-3, 0];
p3 = [5, 5];
p4 = [3, 5];

T = @(t) [t^3, t^2, t, 1];

Px = [p1(1), p2(1), p3(1), p4(1)];
Py = [p1(2), p2(2), p3(2), p4(2)];

X = @(t) T(t) * Mb * Px';
Y = @(t) T(t) * Mb * Py';

t_vals = linspace(0, 1, 100);
X_vals = arrayfun(X, t_vals);
Y_vals = arrayfun(Y, t_vals);

% Second half of the curve
p5 = [3, 5];
p6 = [1, 5];
p7 = [9, 0];
p8 = [3, 0];

Px1 = [p5(1), p6(1), p7(1), p8(1)];
Py1 = [p5(2), p6(2), p7(2), p8(2)];

X1 = @(t) T(t) * Mb * Px1';
Y1 = @(t) T(t) * Mb * Py1';

X1_vals = arrayfun(X1, t_vals);
Y1_vals = arrayfun(Y1, t_vals);

figure;
plot(X_vals, Y_vals, 'LineWidth', 2);
hold on;
plot(X1_vals, Y1_vals, 'LineWidth', 2);
grid on;
axis equal;
title('Combined Bezier Curves');
xlabel('X');
ylabel('Y');
legend('Curve 1', 'Curve 2');
hold off;
