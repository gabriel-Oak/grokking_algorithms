// Gerar 1000 nomes ordenados
final searchingList = List.generate(
  9999999,
  (index) => 'Nome${index.toString().padLeft(7, '0')}',
);
