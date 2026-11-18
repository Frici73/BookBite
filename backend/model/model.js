const sql = require("mysql2/promise")

const bookbiteDB = sql.createPool({
    host:'localhost',
    user:'root',
    password: '',
    database: 'bookbite'
})

module.exports = {
    cimKereso: async(type) => {
        const [anything] = null
        if (type !== "") { // ha van konkrét típus arra keresünk, pl könyv, képregény, verseskötet
            anything = await bookbiteDB.query("", [type])
        }
        else {
            anything = await bookbiteDB.query("")
        }

        return anything
    }
}
