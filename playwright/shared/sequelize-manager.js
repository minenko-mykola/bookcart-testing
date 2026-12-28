import dotenv from "dotenv";
import {Sequelize} from "sequelize";
import {readFileSync} from "node:fs";

dotenv.config({ override : false });

class SequelizeManager
{
    constructor(){

        this.sequelize = new Sequelize({
            dialect: process.env.TEST_DIALECT || "mysql",
            host: process.env.TEST_HOST || "test",
            database: process.env.TEST_DATABASE || "test-database",
            port: process.env.TEST_PORT || 3306,
            username: process.env.TEST_USERNAME || "test",
            password: process.env.TEST_PASSWORD || "test",
            multipleStatements: true,
            logging: false,
            dialectOptions: {
                multipleStatements: true,
                allowPublicKeyRetrieval: true
            },

        })
    }

    async connect()
    {
        try
        {
            await this.sequelize.authenticate({ logging: false });
        }
        catch(error)
        {
            console.log(`Failed to connect to MySQL: ${error}`);
            throw error;
        }
    }

    async disconnect()
    {
        try
        {
            await this.sequelize.close();
        }
        catch(error)
        {
            console.log(`Failed to close MySQL: ${error}`);
            throw error;
        }
    }

    async backupToInitial ()
    {
        await this.backupDatabase("../Docker/dumps/dump-bookcart_db_test-initial.sql");
    }

    async backupToEmpty()
    {
        await this.backupDatabase("../Docker/dumps/dump-bookcart_db_test-empty-db.sql")
    }

    async backupToSamePrice()
    {
        await this.backupDatabase("../Docker/dumps/dump-bookcart_db_test-the-same-price.sql")
    }

    async backupDatabase(filename)
    {
        try
        {
            const file = readFileSync(filename,"utf-8")

            try {
                await this.sequelize.query(file)
            } catch (err) {
                console.error('Unable to connect to the database:', err)
            }
        }
        catch(error)
        {
            console.log(`Failed to backup MySQL: ${error}`);
            throw error;
        }
    }
}

export const sequelizeManager = new SequelizeManager();