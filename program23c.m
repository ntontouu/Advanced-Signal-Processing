% ΚΑΘΑΡΙΣΜΟΣ ΜΕΤΑΒΛΗΤΩΝ ΚΑΙ ΟΘΟΝΗΣ
clear; clc;

% ΟΡΙΣΜΟΣ ΟΝΟΜΑΤΟΣ ΑΡΧΕΙΟΥ ΚΑΙ ΕΛΕΓΧΟΣ ΥΠΑΡΞΗΣ ΣΤΟΝ ΤΡΕΧΟΝΤΑ ΦΑΚΕΛΟ
onoma_arxeiou = 'ecg.txt';
if exist(onoma_arxeiou, 'file') ~= 2
    error('To arxeio ecg.txt den brethike ston trexonta fakelo.');
end

% ΑΝΑΓΝΩΣΗ ΤΟΥ ΠΛΗΡΟΥΣ ΣΗΜΑΤΟΣ ΑΠΟ ΤΟΝ ΔΙΣΚΟ
olokliro_kardiografima = sread(onoma_arxeiou);

% ΚΑΘΟΡΙΣΜΟΣ ΟΡΙΩΝ ΚΑΙ ΔΗΜΙΟΥΡΓΙΑ ΛΟΓΙΚΗΣ ΜΑΣΚΑΣ ΕΠΙΛΟΓΗΣ ΔΕΙΓΜΑΤΩΝ
plithos_deigmatwn = numel(olokliro_kardiografima);
deiktes_deigmatwn = 1:plithos_deigmatwn;
arxiko_orio = 100;
teliko_orio = 1000;
logiki_maska = (deiktes_deigmatwn >= arxiko_orio) & (deiktes_deigmatwn <= teliko_orio);

% ΕΞΑΓΩΓΗ ΥΠΟΣΗΜΑΤΟΣ ΑΠΟ ΤΗ ΘΕΣΗ 100 ΕΩΣ ΤΗ ΘΕΣΗ 1000
tmima_simatos = olokliro_kardiografima(logiki_maska);
deiktes_tmimatos = deiktes_deigmatwn(logiki_maska);

% ΑΠΕΙΚΟΝΙΣΗ ΤΟΥ ΑΠΟΚΟΜΜΕΝΟΥ ΣΗΜΑΤΟΣ ΣΕ ΔΙΚΟΥΣ ΤΟΥ ΑΞΟΝΕΣ
parathyro_tmimatos = figure('Name', 'Tmima 100-1000');
axones_tmimatos = axes('Parent', parathyro_tmimatos);
line(deiktes_tmimatos(:), tmima_simatos(:), 'Parent', axones_tmimatos, ...
    'Color', [0.1 0.45 0.2], 'LineWidth', 1.1);

% ΡΥΘΜΙΣΗ ΟΡΙΩΝ ΑΞΟΝΑ ΠΛΕΓΜΑΤΟΣ ΚΑΙ ΕΤΙΚΕΤΩΝ
set(axones_tmimatos, 'Box', 'on', 'XGrid', 'on', 'YGrid', 'on', ...
    'XLim', [arxiko_orio teliko_orio]);
xlabel(axones_tmimatos, 'Deigmata');
ylabel(axones_tmimatos, 'Platos');
title(axones_tmimatos, 'Tmima ECG (100 - 1000)');