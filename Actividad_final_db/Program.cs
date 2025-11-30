using System;
using Microsoft.Data.SqlClient;
class ActividadFinalDB
{
    static string ConnectionString = "Server=localhost;Database=GestionProyectosInvestigacion_db_v3;Trusted_Connection=True;TrustServerCertificate=True;";

    static void Main(string[] args)
    {
        Console.WriteLine("CONSULTAS AUTOMATICAS A LA DB\n");

        SelectInfoFromDB();
        SelectInfoFromDb_v2();
        InsertInfoIntoDb();
        UpdateDbInfo();
        DeleteDbInfo();

        Console.WriteLine("\n SE HAN REALIZADO TODAS LAS CONSULTAS");
        Console.ReadKey();
    }


    static void SelectInfoFromDB()
    {
        Console.WriteLine("\n--- Consultar autores y sus respectivas publicaciones ---");

        string consultaSQL = @"
            SELECT * From profesores;
        ";

        using var conn = new SqlConnection(ConnectionString);
        conn.Open();
        SqlCommand cmd = new SqlCommand(consultaSQL, conn);

        SqlDataReader reader = cmd.ExecuteReader();

        while (reader.Read())
        {
            Console.WriteLine($"Id_profesores: {reader["id_profesores"]} | nombre: {reader["nombre"]}" +
                $"| Apellido: {reader["apellidos"]}" +
                $"| Despacho: {reader["despacho"]}" +
                $"| Telefono: {reader["telefono"]}" +
                $"| EsDoctor: {reader["es_doctor"]}");
        }
    }

    static void SelectInfoFromDb_v2()
    {
    
        Console.WriteLine("\n--- Consultar publicaciones segun el tipo de revista ---");

        string sql = @"
    SELECT 
        r.id_revista,
        r.nombre_revista,
        r.editorial,
        COUNT(pr.id_publicacion) AS total_publicaciones
    FROM revistas r
    LEFT JOIN publicaciones_revistas pr 
        ON pr.id_revista = r.id_revista
    GROUP BY r.id_revista, r.nombre_revista, r.editorial;
";

        using (SqlConnection conn = new SqlConnection(ConnectionString))
        {
            conn.Open();
            SqlCommand cmd = new SqlCommand(sql, conn);

            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                Console.WriteLine(
            $"ID Revista: {reader["id_revista"]} | " +
            $"Nombre: {reader["nombre_revista"]} | " +
            $"Editorial: {reader["editorial"]} | " +
            $"Total Publicaciones: {reader["total_publicaciones"]}"
        );
            }
        }
    }

    static void InsertInfoIntoDb()
    {
        Console.WriteLine("\n--- Insertar un nuevo profesor dentro de la DB ---");

        string consultaSQL = @"
    INSERT INTO profesores (nombre, apellidos, despacho, telefono, es_doctor)
    VALUES ('Nathan', 'Gama', 'D700', '3101010101', 1);
";

        using var conn = new SqlConnection(ConnectionString);
        conn.Open();

        SqlCommand cmd = new SqlCommand(consultaSQL, conn);

        int filasAfectadas = cmd.ExecuteNonQuery();

        Console.WriteLine($"Filas insertadas: {filasAfectadas}");

    }


    static void UpdateDbInfo()
    {
        Console.WriteLine("\n--- Actualizar información de un profesor ---");

        string consultaSQL = @"
        UPDATE profesores
        SET telefono = '3005558899'
        WHERE nombre = 'Carlos' AND apellidos = 'Gómez Ruiz';

        SELECT * FROM profesores
        WHERE nombre = 'Carlos' AND apellidos = 'Gómez Ruiz';
    ";

        using var conn = new SqlConnection(ConnectionString);
        conn.Open();

        SqlCommand cmd = new SqlCommand(consultaSQL, conn);
        SqlDataReader reader = cmd.ExecuteReader();

        Console.WriteLine("Datos después de la actualización:");

        while (reader.Read())
        {
            Console.WriteLine(
                $"ID: {reader["id_profesores"]} | " +
                $"Nombre: {reader["nombre"]} | " +
                $"Apellidos: {reader["apellidos"]} | " +
                $"Telefono: {reader["telefono"]} | " +
                $"Despacho: {reader["despacho"]} | " +
                $"EsDoctor: {reader["es_doctor"]}"
            );
        }
    }

    static void DeleteDbInfo()
    {
        Console.WriteLine("\n--- Eliminar un profesor por ID ---");

        string consultaSQL = @"
        DELETE FROM profesores
        WHERE id_profesores = 1;
    ";

        using var conn = new SqlConnection(ConnectionString);
        conn.Open();

        SqlCommand cmd = new SqlCommand(consultaSQL, conn);

        int filas = cmd.ExecuteNonQuery();
        Console.WriteLine($"Filas eliminadas: {filas}");
    }
}
