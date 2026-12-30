% Calculate transmission losses

function[P_losses, P_total_loss, I_lines] = line_losses (V, Z12, Z23, Z13, baseMVA)

%Line currents
I12 = (V(1) - V(2)) / Z12;
I23 = (V(2) - V(3))/ Z23;
I13 = (V(1) - V(3)) / Z13;

%Active power losses (MW)
P_loss12 = abs(I12)^2 * real(Z12) * baseMVA;
P_loss23 = abs(I23)^2 * real(Z23) * baseMVA;
P_loss13 = abs(I13)^2 * real(Z13) * baseMVA;
P_losses = [P_loss12, P_loss23, P_loss13];

%Storing individual line losses
P_losses = [P_loss12; P_loss23; P_loss13];

%Total transmission losses
P_total_loss = sum(P_losses);

%Storing line currents
I_lines = [I12; I23; I13];

end 