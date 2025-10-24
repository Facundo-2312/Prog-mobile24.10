import 'package:dbauto/DatabaseHelper.dart';
import 'package:dbauto/auto.dart';

class AutoDAO {
  final Databasehelper _databasehelper = Databasehelper();

  //Insert de objetos auto
  Future<void> addAuto(Auto a) async{
    final db = await _databasehelper.database;
    await db.insert('auto', a.toMap());
  }

  //Update de objetos auto
  Future<void> updateAuto(Auto a) async{
    final db = await _databasehelper.database;
    await db.update('auto', a.toMap(), where: "id = ?", whereArgs: [a.id]);
  }

  //Delete de objetos auto
  Future<void> deleteAuto(Auto a) async{
    final db = await _databasehelper.database;
    await db.delete('auto', where: "id = ?", whereArgs: [a.id]);
  }

  //Select de objetos auto
  Future<List<Auto>> getAuto() async{
    final db = await _databasehelper.database;
    final List<Map<String, dynamic>> maps = await db.query('auto');
    return List.generate(maps.length, (index) {
      return Auto.fromMap(maps [index]);
    });
  }
}