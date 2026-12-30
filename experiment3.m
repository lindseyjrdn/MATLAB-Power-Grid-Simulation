%experiment 3: transmission line loss analysis

clc; 
clear;
close all;
system_data;
load_factors =[1 1.25 1.5 1.75 2];

%storing original loads
P_original = P_load;
Q_original = Q_load;

n = length(load_factors);

%result arrays
total_demand = zeros(1,n);

loss12 = NaN(1,n);
loss23 = NaN(1,n);
loss13 = NaN(1,n);

total_losses = NaN(1,n);

% running each loading scenario
for k = 1:n

    %adjust electrical demand
    P_load = P_original * load_factors(k);
    Q_load = Q_original * load_factors(k);

    %total active power demand
    total_demand(k) = sum(P_load);

    %run power flow
    [V, iterations, converged] = power_flow(Ybus, P_load, Q_load, baseMVA, V1);

    if converged

        %transmission line losses
        [P_losses, P_total_loss, I_lines] = line_losses(V, Z12, Z23, Z13, baseMVA);

        %store individual line losses
        loss12(k) = P_losses(1);
        loss23(k) = P_losses(2);
        loss13(k) = P_losses(3);

        %store total losses
        total_losses(k) = P_total_loss;

        fprintf('\nScenario %d\n', k);
        fprintf('Total Demand: %.2f MW\n', total_demand(k));

        fprintf('Line 1-2 Loss: %.6f MW\n', loss12(k));
        fprintf('Line 2-3 Loss: %.6f MW\n', loss23(k));
        fprintf('Line 1-3 Loss: %.6f MW\n', loss13(k));

        fprintf('Total Losses: %.6f MW\n', total_losses(k));

    else

        fprintf('\nScenario %d did not converge.\n', k);

    end

end

%graph 1: individual line losses vs demand
figure;
plot(total_demand, loss12, '-o', 'LineWidth', 2);
hold on;

plot(total_demand, loss23, '-s', 'LineWidth', 2);

plot(total_demand, loss13, '-^', 'LineWidth', 2);

xlabel('Total Electrical Demand (MW)');
ylabel('Active Power Loss (MW)');

title('Transmission Line Losses vs Electrical Demand');

legend('Line 1-2', 'Line 2-3', 'Line 1-3');

grid on;
saveas(gcf,'Individual_Line_Losses.png');

%percentage contribution to normal demand
percentage12=(loss12(1)/total_losses(1))*100;
percentage23 = (loss23(1)/total_losses(1))*100;
percentage13=(loss13(1)/total_losses(1))*100;

%storing percentages
percentages=[percentage12 percentage23 percentage12];

%bar graph

figure;
bar(percentages);
set(gca,'XTickLabel',{'Line 1-2','Line 2-3','Line 1-3'});

ylabel('Percentage of Total Losses (%)');
title('Transmission Line Loss Contributions');
grid on;
saveas(gcf,'Line_Loss_Percentages.png');

%results table

Results = table(load_factors',total_demand',loss12',loss23',loss13',total_losses','VariableNames', ...
    {'LoadFactor', 'Demand_MW', 'Loss12_MW','Loss23_MW', 'Loss13_MW', 'TotalLoss_MW'});

disp('Experiment 3 Results:');

disp(Results);
writetable(Results, 'Experiment3_Results.csv');

