%experiment 4: different load power factors

clc;
clear
close all
system_data;

%power factor scenarios
PF_values=[1 0.95 0.90 0.85 0.80];

P_original=P_load;
n=length(PF_values);
%results array
Q_total_results = zeros(1,n);
V2_results=NaN(1,n);
V3_results=NaN(1,n);

loss_results=NaN(1,n);

%running simulation for each power factor
for k = 1:n

    %current power factor
    PF = PF_values(k);

    %keep active power constant
    P_load = P_original;

    %reactive power for lagging PF
    Q_load = P_load * tan(acos(PF));

    %total reactive power demand
    Q_total_results(k) = sum(Q_load);

    %run power flow
    [V, iterations, converged] = power_flow(Ybus, P_load, Q_load, baseMVA, V1);

    if converged
        %voltage magnitudes
        Vm = abs(V);

        %store bus voltages
        V2_results(k) = Vm(2);
        V3_results(k) = Vm(3);

        %transmission line losses
        [P_losses, P_total_loss, I_lines] = line_losses(V, Z12, Z23, Z13, baseMVA);

        %store total transmission losses
        loss_results(k) = P_total_loss;

        fprintf('\nScenario %d\n', k);

        fprintf('Power Factor: %.2f\n', PF);

        fprintf('Total Reactive Power: %.4f MVAr\n',Q_total_results(k));

        fprintf('Bus 2 Voltage: %.6f p.u.\n', Vm(2));

        fprintf('Bus 3 Voltage: %.6f p.u.\n', Vm(3));

        fprintf('Total Losses: %.6f MW\n', P_total_loss);

        fprintf('Iterations: %d\n', iterations);

    else

        fprintf('\nScenario %d did not converge.\n', k);

    end

end

%graph 1: bus voltage vs power factor

figure;
plot(PF_values, V2_results, '-o', 'LineWidth', 2);
hold on;

plot(PF_values, V3_results, '-s', 'LineWidth', 2);
xlabel('Load Power Factor');
ylabel('Voltage Magnitude (p.u.)');
title('Bus Voltage vs Load Power Factor');
legend('Bus 2', 'Bus 3');

grid on;
saveas(gcf, 'Voltage_vs_PowerFactor.png');

%graph 2: transmission losses vs power factor

figure;
plot(PF_values, loss_results, '-o', 'LineWidth', 2);
xlabel('Load Power Factor');
ylabel('Total Transmission Losses (MW)');
title('Transmission Losses vs Load Power Factor');

grid on;
saveas(gcf, 'Losses_vs_PowerFactor.png');

%results table

Results = table(PF_values',Q_total_results', V2_results',V3_results',loss_results','VariableNames', ...
    {'PowerFactor', 'ReactivePower_MVAr','Bus2_Voltage', 'Bus3_Voltage', 'Losses_MW'});

disp('Experiment 4 Results:');
disp(Results);
writetable(Results, 'Experiment4_Results.csv');