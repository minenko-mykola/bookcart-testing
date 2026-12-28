import {sequelizeManager} from "./sequelize-manager.js";

export async function beforeEach() 
{
    await sequelizeManager.backupToInitial();
}