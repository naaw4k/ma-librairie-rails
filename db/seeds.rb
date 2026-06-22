# db/seeds.rb
CartItem.destroy_all
Wishlist.destroy_all
Book.destroy_all

books = [
  { title: "Le Petit Prince", author: "A. de Saint-Exupéry", description: "Conte philosophique intemporel.", price: 12.50 },
  { title: "1984", author: "George Orwell", description: "Dystopie sur la surveillance totale.", price: 9.90 },
  { title: "L'Étranger", author: "Albert Camus", description: "L'absurdité de l'existence humaine.", price: 8.50 },
  { title: "Harry Potter 1", author: "J.K. Rowling", description: "L'éveil à la magie.", price: 15.00 },
  { title: "Orgueil et Préjugés", author: "Jane Austen", description: "Romance classique britannique.", price: 10.20 },
  { title: "Le Seigneur des Anneaux", author: "J.R.R. Tolkien", description: "La grande épopée fantasy.", price: 25.00 },
  { title: "L'Alchimiste", author: "Paulo Coelho", description: "Quête de la légende personnelle.", price: 11.00 },
  { title: "Crime et Châtiment", author: "F. Dostoïevski", description: "Dilemme moral et psychologique.", price: 13.50 },
  { title: "La Métamorphose", author: "Franz Kafka", description: "L'aliénation d'un homme-insecte.", price: 7.50 },
  { title: "Le Meilleur des mondes", author: "Aldous Huxley", description: "Une société conditionnée.", price: 9.50 },
  { title: "Madame Bovary", author: "Gustave Flaubert", description: "Le désir et l'ennui provincial.", price: 8.90 },
  { title: "Le Rouge et le Noir", author: "Stendhal", description: "Ascension sociale d'un ambitieux.", price: 11.20 },
  { title: "Les Misérables", author: "Victor Hugo", description: "La justice, la misère et l'espoir.", price: 18.00 },
  { title: "Candide", author: "Voltaire", description: "Satire philosophique sur l'optimisme.", price: 6.50 },
  { title: "Bel-Ami", author: "Guy de Maupassant", description: "La conquête du pouvoir par un arriviste.", price: 7.80 },
  { title: "L'Écume des jours", author: "Boris Vian", description: "Poésie surréaliste et tragédie.", price: 9.20 },
  { title: "Le Père Goriot", author: "Honoré de Balzac", description: "La tragédie de la paternité.", price: 8.50 },
  { title: "Dracula", author: "Bram Stoker", description: "Le mythe du vampire moderne.", price: 10.00 },
  { title: "Frankenstein", author: "Mary Shelley", description: "Les limites de la création humaine.", price: 9.00 },
  { title: "Don Quichotte", author: "Miguel de Cervantes", description: "Le chevalier errant idéaliste.", price: 14.00 },
  { title: "Le Nom de la rose", author: "Umberto Eco", description: "Enquête médiévale mystérieuse.", price: 12.00 },
  { title: "Fahrenheit 451", author: "Ray Bradbury", description: "Un monde où les livres brûlent.", price: 9.80 },
  { title: "L'Attrape-cœurs", author: "J.D. Salinger", description: "La rébellion adolescente.", price: 9.50 },
  { title: "Cent ans de solitude", author: "G. García Márquez", description: "Magie et histoire familiale.", price: 13.00 },
  { title: "Le Portrait de Dorian Gray", author: "Oscar Wilde", description: "La quête de l'éternelle jeunesse.", price: 8.90 },
  { title: "Les Fleurs du Mal", author: "Charles Baudelaire", description: "Poèmes de la modernité.", price: 7.00 },
  { title: "Le Rivage des Syrtes", author: "Julien Gracq", description: "Attente et mystère guerrier.", price: 11.50 },
  { title: "Si c'est un homme", author: "Primo Levi", description: "Témoignage sur la survie.", price: 10.50 },
  { title: "La Peste", author: "Albert Camus", description: "Résistance face à l'inéluctable.", price: 9.50 },
  { title: "Le vieil homme et la mer", author: "Ernest Hemingway", description: "La lutte contre les éléments.", price: 7.90 }
]

books.each do |book_data|
  Book.create!(book_data)
end

puts "La bibliothèque contient maintenant #{Book.count} livres."
