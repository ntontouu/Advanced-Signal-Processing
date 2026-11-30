u = @(t) t >= 0;
t6 = -1:0.01:5;
z6 = (exp(-t6) - exp(-2*t6)) .* u(t6); 

figure(3);
plot(t6, z6, 'LineWidth', 2);
title('Άσκηση 6: z(t) = (e^{-t} - e^{-2t})u(t)');
xlabel('t'); ylabel('z(t)');
grid on;