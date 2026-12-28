import {sequelizeManager} from "./sequelize-manager";

export async function afterEach() 
{
    await sequelizeManager.backupToInitial();
}