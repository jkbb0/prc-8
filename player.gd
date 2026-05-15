var db # Variable para la base de datos
var db_path = "user://game_data.db"

func save_highscore(p_name, p_score):
	db = SQLite.new()
	db.path = db_path
	db.open_db()
	
	# Crear tabla si no existe
	db.query("CREATE TABLE IF NOT EXISTS highscores (id INTEGER PRIMARY KEY, player_name TEXT, max_score INTEGER);")
	
	# Insertar el record
	var query = "INSERT INTO highscores (player_name, max_score) VALUES ('%s', %d);" % [p_name, p_score]
	db.query(query)
	db.close_db()
