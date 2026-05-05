# CityCredit Project

## Overview

CityCredit is an ASP.NET web application designed to manage property rental applications, landlord information, and agent operations. The project follows a layered architecture pattern with separation of concerns across Business Logic Layer (BLL), Data Access Layer (DAL), and View (Presentation) layers.

## Project Structure

```
CityCredit/
├── bll/                          # Business Logic Layer
│   ├── entity/                   # Business entities
│   │   └── PropertyQuestion.cs
│   └── Landlord/                 # Landlord-related business logic
│       └── ManageProperty.cs
│
├── dal/                          # Data Access Layer
│   ├── Agent/                    # Agent-related data access
│   │   └── Applicant_entity.cs
│   ├── common/                   # Shared data access utilities
│   │   ├── DataAccessHelper.cs
│   │   └── securityParameter.cs
│   └── Landlord/                 # Landlord-related data access
│       ├── Application_entity.cs
│       ├── ManageApplication.cs
│       ├── ManageProperty.cs
│       └── Property_entity.cs
│
├── view/                         # Presentation Layer (ASP.NET Pages)
│   ├── Account/                  # User account management
│   ├── Admin/                    # Administrative pages
│   ├── Agent/                    # Agent-related pages
│   ├── Landlord/                 # Landlord-related pages
│   ├── control/                  # User controls
│   ├── Scripts/                  # JavaScript files
│   ├── Styles/                   # CSS files
│   ├── Utilities/                # Utility pages
│   ├── About.aspx
│   ├── Privacy.aspx
│   ├── Terms.aspx
│   ├── Default.aspx              # Home page
│   ├── Global.asax               # Application events
│   └── Site.Master               # Master page template
│
├── Web References/               # Web service references
│   └── wsGateway/
│
├── bin/                          # Compiled binaries
├── obj/                          # Build artifacts
├── Properties/                   # Project properties
│   └── AssemblyInfo.cs
│
├── CityCredit.csproj             # Project file
├── Web.config                    # Application configuration
├── Web.Debug.config              # Debug configuration
└── Web.Release.config            # Release configuration
```

## Prerequisites

- Visual Studio 2010 or later
- .NET Framework 4.0 or compatible version
- IIS (Internet Information Services) for local hosting
- SQL Server (or compatible database)

## Getting Started

### 1. Clone or Extract the Project
```bash
cd "d:\MY FILES\DEVELOPMENT\CITI CREDIT PROJECT\CitiCredit Project"
```

### 2. Open the Solution
- Open `CityCredit.sln` in Visual Studio
- Wait for NuGet packages to restore (if applicable)

### 3. Build the Project
- Right-click on the solution and select **Build Solution**
- Or use: `Build > Build Solution` menu

### 4. Configure the Database
- Update connection strings in `Web.config`
- Run any necessary database migrations

### 5. Run the Application
- Set `Default.aspx` as the startup page
- Press `F5` to start debugging
- The application will open in your default browser

## Project Layers

### Business Logic Layer (BLL)
Located in `/bll/`, this layer contains business logic and rules:
- Property management logic
- Business entities
- Calculations and validations

### Data Access Layer (DAL)
Located in `/dal/`, this layer handles all database operations:
- CRUD operations for entities
- Query execution
- Security parameters and helpers
- Separate modules for Agent and Landlord data

### Presentation Layer (View)
Located in `/view/`, contains ASP.NET pages and controls:
- User interface pages
- Master pages and controls
- Static assets (scripts, styles, images)
- Role-specific pages (Account, Admin, Agent, Landlord)

## Configuration

### Web.config
Key configuration areas:
- Database connection strings
- Authentication settings
- Application settings
- Custom error handling

### Debug vs Release
- `Web.Debug.config`: Debug-specific settings
- `Web.Release.config`: Production-specific settings

## Building for Production

1. Set build configuration to **Release**:
   - `Build > Configuration Manager`
   - Set Active Solution Configuration to **Release**

2. Publish the application:
   - Right-click project > **Publish**
   - Follow the publish wizard
   - Use `CityCredit.Publish.xml` for publish settings

## Deployment

- Application is deployed to IIS as an ASP.NET web application
- Ensure target server has .NET Framework 4.0 installed
- Configure database access on target server
- Update Web.config for production environment

## Web References

The project includes web service references in `Web References/wsGateway/`:
- External gateway integration
- Update service reference if endpoints change

## Development Guidelines

### Code Organization
- Keep business logic in BLL layer
- Database operations in DAL layer
- UI logic in View layer

### Naming Conventions
- Classes: PascalCase (e.g., `ManageProperty`)
- Methods: PascalCase (e.g., `GetPropertyInfo()`)
- Files: Match class names (e.g., `ManageProperty.cs`)

### Security
- Use `securityParameter.cs` utilities for secure database access
- Validate all user inputs
- Use parameterized queries to prevent SQL injection

## Troubleshooting

### Build Issues
- Clean solution: `Build > Clean Solution`
- Rebuild: `Build > Rebuild Solution`
- Check NuGet package status

### Runtime Issues
- Check `Web.config` connection strings
- Verify database is accessible
- Check IIS configuration
- Review application event logs

## Related Files

- `CityCredit.sln`: Solution file
- `UpgradeLog.htm`: Project upgrade history
- `Backup/`: Backup copy of project files

## License

[Add your license information here]

## Contact & Support

[Add project contact or support information]
