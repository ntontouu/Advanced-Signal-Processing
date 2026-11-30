u = @(t) t >= 0;
t4 = 0:0.1:10;
h4 = (t4 == 5) + 0.5 * (t4 == 7);
figure(1);
stem(t4, h4, 'filled', 'LineWidth', 1.5);
title('Άσκηση 4: h(t) = \delta(t-5) + 0.5\delta(t-7)');
xlabel('t'); ylabel('h(t)');
grid on;