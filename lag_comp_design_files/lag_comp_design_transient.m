G = tf([2], [1 2 0]);
D = tf([1 0.1], [1 0.01]);
Sys_Uncomp = feedback(G, 1);
Sys_Comp   = feedback(D*G, 1);
t = 0:0.01:15;
[y_uncomp, t_out] = step(Sys_Uncomp, t);
[y_comp, ~]       = step(Sys_Comp, t);
figure
grid on
plot(t, y_uncomp, 'r--', 'LineWidth', 2); hold on;
plot(t, y_comp, 'b-', 'LineWidth', 2);
yline(1, 'k:', 'Reference (Step=1)', 'LineWidth', 1.5);
legend('Uncompensated System', 'Compensated System', 'Reference Input');
title('Step Response Comparison (Transient Analysis)');
xlabel('Time (seconds)');
ylabel('Amplitude');