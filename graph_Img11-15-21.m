img11 = [
    71.9033   72.0937   26.9941
    80.1290   80.3826   36.7407
    85.2412   85.7476   47.6646
    87.2200   87.8814   53.9615
    90.1407   91.0389   68.6840
    91.7630   92.8032   82.6956
];

img15 = [
    79.3560   80.1494   12.6783
    84.4588   85.2756   19.9962
    87.8632   88.7692   28.2090
    89.2331   90.2186   32.9989
    91.3896   92.4974   43.7379
    92.6466   93.8397   53.2369
];

img21 = [
    91.2690   91.3248   15.2090
    93.7050   93.7930   23.7908
    95.2324   95.4093   33.6885
    95.8421   96.0677   39.6434
    96.7568   97.0593   53.7577
    97.2787   97.6282   67.0130
];

figure('Color', [0.79 0.79 0.79], 'Position', [100 100 650 480]);

curvas = semilogy( ...
    img11(:,1), img11(:,3), 'r-*', img11(:,2), img11(:,3), 'r--*', ...
    img15(:,1), img15(:,3), 'b-o', img15(:,2), img15(:,3), 'b--o', ...
    img21(:,1), img21(:,3), 'g-s', img21(:,2), img21(:,3), 'g--s', ...
    'LineWidth', 0.9, 'MarkerSize', 7);
set(curvas(5:6), 'Color', [0 0.55 0]);

ejes = gca;
set(ejes, 'Color', 'white', 'XColor', 'black', 'YColor', 'black', ...
    'Box', 'on', 'TickDir', 'in', 'XTick', 70:5:100, ...
    'YTick', [10 100], 'YTickLabel', {'10^{1}', '10^{2}'}, ...
    'TickLabelInterpreter', 'tex', 'YMinorTick', 'on');
xlim(ejes, [70 100]);
ylim(ejes, [10 100]);

xlabel(ejes, 'RC (%)', 'Color', 'black');
ylabel(ejes, 'MSE', 'Color', 'black');
title(ejes, {'Img11, Img15 e Img21 MSE vs RC'; ...
    'Factores de calidad: 30  50  80  100  150  200'}, ...
    'Color', 'black', 'FontWeight', 'normal');

legend(ejes, curvas, ...
    {'Img11 dflt', 'Img11 custom', 'Img15 dflt', 'Img15 custom', ...
     'Img21 dflt', 'Img21 custom'}, ...
    'Location', 'northeastoutside', 'Color', 'white', ...
    'TextColor', 'black', 'EdgeColor', 'black');

set(ejes, 'Position', [0.14 0.11 0.48 0.80]);