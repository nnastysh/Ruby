import './App.css';
import axios from "axios";
import { useEffect, useState } from 'react';
import Cities from "./components/cities";
import Events from "./components/events";
import Prices from "./components/prices";
import TypeMks from "./components/typeMks";
import Language from "./components/languages";
import CategoriesOfVisitors from "./components/categoriesOfVisitors";
import AmountGroups from "./components/amountGroups";
import Formats from "./components/formats";
import HoldingTimes from "./components/holdingTimes";
import Clients from "./components/clients";

const API_URL_CITIES = "http://localhost:3000/api/v1/cities";
const API_URL_EVENTS = "http://localhost:3000/api/v1/events";
const API_URL_PRICES = "http://localhost:3000/api/v1/prices";
const API_URL_TYPE_MKS = "http://localhost:3000/api/v1/type_mks";
const API_URL_LANGUAGES = "http://localhost:3000/api/v1/languages";
const API_URL_CATEGORIES_OF_VISITORS = "http://localhost:3000/api/v1/categories_of_visitors";
const API_URL_AMOUNT_GROUPS = "http://localhost:3000/api/v1/amount_groups";
const API_URL_FORMATS = "http://localhost:3000/api/v1/formats";
const API_URL_HOLDING_TIMES = "http://localhost:3000/api/v1/holding_times";
const API_URL_CLIENTS = "http://localhost:3000/api/v1/clients";

function App() {
  const [cities, setCities] = useState([]);
  const [events, setEvents] = useState([]);
  const [selectedTable, setSelectedTable] = useState(null);

  // Завантаження даних
  useEffect(() => {
    let mounted = true;

    const fetchData = async (url, setState) => {
      try {
        const response = await axios.get(url);
        if (mounted) {
          console.log(response.data); // Для налагодження
          setState(response.data);
        }
      } catch (error) {
        console.error(`Error fetching ${url}:`, error);
      }
    };

    fetchData(API_URL_CITIES, setCities);
    fetchData(API_URL_EVENTS, setEvents);

    return () => {
      mounted = false;
    };
  }, []);

  // Відображення таблиці
  const renderTable = () => {
    if (selectedTable === "cities") {
      return (
        <table>
          <thead>
            <tr>
              <th>ID</th>
              <th>City Name</th>
              
            </tr>
          </thead>
          <tbody>
            {cities.map((city) => (
              <tr key={city.id}>
                <td>{city.id}</td>
                <td>{city.city}</td>
                
              </tr>
            ))}
          </tbody>
        </table>
      );
    }

    if (selectedTable === "events") {
      return (
        <table>
          <thead>
            <tr>
              <th>ID</th>
              <th>Topic</th>
              <th>City ID</th>
              
            </tr>
          </thead>
          <tbody>
            {events.map((event) => (
              <tr key={event.id}>
                <td>{event.id}</td>
                <td>{event.topic}</td>
                <td>{event.city_id}</td>
                
              </tr>
            ))}
          </tbody>
        </table>
      );
    }

    return <p>Натисніть на таблицю, щоб побачити дані</p>;
  };

  // Основний рендеринг
  return (
    <div className="App">
      <h1>Виберіть таблицю</h1>
      <button onClick={() => setSelectedTable("cities")}>Cities</button>
      <button onClick={() => setSelectedTable("events")}>Events</button>

      <div>{renderTable()}</div>
    </div>
  );
}

export default App;
