k = 1*(10^(-3)); % convertendo mA/V^2 para A/V^2
Vt = 0.6; % em V
L = 0.01; % L representando a letra Lambda

Vds = [0:0.1:5];
Vgs = [0.5;1;1.5;2;2.5;3];

figure; % gera a figura onde irá aparecer o gráfico gerado
hold on; % permite a sobreposição de todas as curvas desejadas

% o for gera o loop que analisa todos os dados fornecidos e separa os resultados,
% assim, cada dado é dividido para finalmente aplicar a equação desejada
for i = 1:length(Vgs)
  vgs = Vgs(i); % define o valor que será analisado nessa rodada do loop
  iD = zeros(size(Vds)); % cria o vetor que guardará os dados finais

  % comparação para definir a equação necessária para cada valor:
  triodo = Vds < (vgs-Vt);
  saturacao = Vds >= (vgs - Vt);

  % aplica o modelo matemático necessário para as regiões de tríodo e saturação:
  iD(triodo) = k*((vgs-Vt)*Vds(triodo)-((Vds(triodo).^2))/2);
  iD(saturacao) = k/2*((vgs-Vt).^2)*(1+L*Vds(saturacao));

  plot(Vds, iD*1000, 'LineWidth', 1.5); % multiplica por 1000 para não ser um gráfico
                                        % com uma visualização de valores muito baixos
end

grid on;
xlabel('V_{DS} (V)');
ylabel('I_{D} (mA)');
title('CURVA CARACTERÍSTICA DE TRANSISTOR MOSFET');
legend('V_{GS} = 0.5V', 'V_{GS} = 1.0V', 'V_{GS} = 1.5V', 'V_{GS} = 2.0V', 'V_{GS} = 2.5V', 'V_{GS} = 3.0V');
% as linhas acima definem como serão visualizadas as informações do gráfico

