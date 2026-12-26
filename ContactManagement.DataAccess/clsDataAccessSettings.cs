using System;

namespace ContactManagement.DataAccess
{
    static class clsDataAccessSettings
    {
        public static readonly string ConnectionString =
            Environment.GetEnvironmentVariable("CONTACTS_CONNECTION_STRING")
            ?? "Server=.;Database=ContactsDB;Integrated Security=True;";
    }
}
