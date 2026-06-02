# MyLittleWealth

A robust personal investment management and analysis platform built to track asset performance, calculate metrics like average cost, and provide comprehensive portfolio data analysis.

## Project Description

MyLittleWealth is designed to solve a common problem faced by individual investors: the fragmentation of financial data across multiple brokerages and platforms. The application serves as a centralized hub where users can document their financial orders, track asset accumulation, and monitor the true profitability of their investments. 

By automating the calculation of complex financial metrics such as Adjusted Average Cost (Preço Médio) and current portfolio allocation percentages, the platform eliminates the need for manual spreadsheet management. The project is developed using a strict iterative approach, prioritizing architectural integrity, secure data containment, and a seamless user experience.

## Technical Overview

The architecture of MyLittleWealth focuses on modern software engineering patterns, containerization, and data consistency. The technology stack was chosen to reflect production grade standards in the industry.

### Backend Framework
* **Django Python Framework:** Utilized as the core monolithic engine. Django was selected due to its robust Object Relational Mapping (ORM) capabilities, strict Model View Template (MVT) modular architecture, and native security features handling authentication and session management.

### Database Management
* **PostgreSQL:** A powerful, open source relational database system chosen over default local file databases to ensure ACID compliance, efficient handling of relational financial data, and seamless scalability in production environments.

### Infrastructure and Containment
* **Docker:** The entire ecosystem is fully containerized. A custom Dockerfile handles the Python runtime isolation, ensuring identical development environments across multiple local machines and operating systems without version drift.
* **Docker Compose:** Serves as the multi container orchestrator, managing the isolated network and data persistence volumes between the Django backend application container and the PostgreSQL database container.

### Frontend Architecture
* **Tailwind CSS and HTMX:** Built with a modern, lightweight approach to user interfaces. It delivers Single Page Application (SPA) speed and responsiveness via reactive HTML extensions without introducing the overhead or build complexity of heavy JavaScript frameworks.

## Current Project Status

The repository currently reflects the foundational infrastructure milestone, including full environment containerization, database routing setup, and initial modular application structural design. Next development cycles will implement database schema migrations, transactional order business logic, and financial data visualization.