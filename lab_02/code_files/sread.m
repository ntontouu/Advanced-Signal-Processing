function exodos_simatos = sread(onoma_arxeiou)
% ΣΥΝΑΡΤΗΣΗ ΑΝΑΓΝΩΣΗΣ ΣΗΜΑΤΟΣ ΑΠΟ ΑΡΧΕΙΟ ΚΕΙΜΕΝΟΥ ΜΕ ΠΑΡΑΚΑΜΨΗ ΚΕΦΑΛΙΔΩΝ

% ΠΡΟΕΠΙΛΕΓΜΕΝΟ ΑΡΧΕΙΟ ΑΝ ΔΕΝ ΔΟΘΕΙ ΟΡΙΣΜΑ
if nargin < 1
    onoma_arxeiou = 'ecg.txt';
end

% ΑΝΟΙΓΜΑ ΑΡΧΕΙΟΥ ΣΕ ΔΥΑΔΙΚΗ ΜΟΡΦΗ ΓΙΑ ΑΚΡΙΒΗ ΜΕΤΑΚΙΝΗΣΗ ΔΕΙΚΤΗ
kanali_arxeiou = fopen(onoma_arxeiou, 'rb');
if kanali_arxeiou == -1
    error('Adynato to anoigma tou arxeiou: %s', onoma_arxeiou);
end

% ΑΝΑΖΗΤΗΣΗ ΤΗΣ ΠΡΩΤΗΣ ΓΡΑΜΜΗΣ ΠΟΥ ΠΕΡΙΕΧΕΙ ΑΡΙΘΜΗΤΙΚΑ ΔΕΔΟΜΕΝΑ
thesi_dedomenwn = -1;
plithos_stilwn = 0;

while ~feof(kanali_arxeiou)
    trexousa_thesi = ftell(kanali_arxeiou);
    grammi_keimenou = fgetl(kanali_arxeiou);
    if ~ischar(grammi_keimenou)
        break;
    end

    % ΔΟΚΙΜΗ ΕΞΑΓΩΓΗΣ ΑΡΙΘΜΩΝ ΑΠΟ ΤΗΝ ΤΡΕΧΟΥΣΑ ΓΡΑΜΜΗ
    dokimi_arithmwn = sscanf(grammi_keimenou, '%f');
    if ~isempty(dokimi_arithmwn)
        thesi_dedomenwn = trexousa_thesi;
        plithos_stilwn = numel(dokimi_arithmwn);
        break;
    end
end

% ΕΛΕΓΧΟΣ ΟΤΙ ΒΡΕΘΗΚΑΝ ΑΡΙΘΜΗΤΙΚΕΣ ΤΙΜΕΣ
if thesi_dedomenwn == -1
    fclose(kanali_arxeiou);
    error('Den brethikan arithmitika dedomena sto arxeio.');
end

% ΕΠΙΣΤΡΟΦΗ ΔΕΙΚΤΗ ΣΤΗΝ ΑΡΧΗ ΤΩΝ ΔΕΔΟΜΕΝΩΝ ΚΑΙ ΜΑΖΙΚΗ ΑΝΑΓΝΩΣΗ
fseek(kanali_arxeiou, thesi_dedomenwn, 'bof');
pinakas_dedomenwn = fscanf(kanali_arxeiou, '%f', [plithos_stilwn, Inf]).';
fclose(kanali_arxeiou);

% ΕΠΙΛΟΓΗ ΜΟΝΟΔΙΑΣΤΑΤΟΥ ΣΗΜΑΤΟΣ ΑΝΑΛΟΓΑ ΜΕ ΤΗ ΔΟΜΗ ΤΟΥ ΑΡΧΕΙΟΥ
[grammes_pinaka, stiles_pinaka] = size(pinakas_dedomenwn);
if grammes_pinaka == 1 || stiles_pinaka == 1
    exodos_simatos = pinakas_dedomenwn(:);
else
    % ΣΕ ΠΟΛΥΚΑΝΑΛΟ ΗΚΓ ΕΠΙΛΕΓΕΤΑΙ Η ΔΕΥΤΕΡΗ ΣΤΗΛΗ ΠΟΥ ΕΧΕΙ ΚΑΘΑΡΕΣ ΚΟΡΥΦΕΣ
    exodos_simatos = pinakas_dedomenwn(:, 2);
end
end