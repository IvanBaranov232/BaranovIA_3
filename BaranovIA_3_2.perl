use common::sense;
require Encode::Locale;
use Encode;

my $input_filename = './hlpl-data.txt';
my $output_filename = './BaranovIA_3_2.txt';

# Мои слоги (из имени и фамилии)
my @my_syllables = qw(И ван Ба ра нов);

# Хеш для подсчета найденных слогов
my %syllable_count;
foreach my $syll (@my_syllables) {
    $syllable_count{$syll} = 0;
}

# Проверяем, существует ли входной файл
unless (-e $input_filename) {
    die "Ошибка: Файл '$input_filename' не найден!\n";
}

# Открываем входной файл
open(my $fh_in, '<:encoding(UTF-8)', $input_filename) or die "Не могу открыть $input_filename: $!";

# Читаем файл и ищем слоги
while (my $line = <$fh_in>) {
    chomp $line;
    
    # Ищем каждый слог в строке
    foreach my $syll (@my_syllables) {
        while ($line =~ /$syll/g) {
            $syllable_count{$syll}++;
        }
    }
}

close($fh_in);

# Записываем результаты в выходной файл
open(my $fh_out, '>:encoding(UTF-8)', $output_filename) or die "Не могу открыть $output_filename: $!";

my $total = 0;
foreach my $syll (@my_syllables) {
    print $fh_out "Слог '$syll': найдено $syllable_count{$syll} раз\n";
    $total += $syllable_count{$syll};
}

print $fh_out "ВСЕГО НАЙДЕНО СЛОГОВ: $total\n";


close($fh_out);

print "Готово! Результаты сохранены в $output_filename\n";
print "\nВсего найдено слогов: $total\n";
