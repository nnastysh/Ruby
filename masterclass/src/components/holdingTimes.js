import React from 'react';

function HoldingTimes(props) {
    return (
        <div>
            <h1>These holding times are from the API</h1>
            {props.holdingTimes && props.holdingTimes.length > 0 ? (
                props.holdingTimes.map((time) => (
                    <div key={time.id}>
                        <h2>Time: {time.time}</h2>
                        <p>Day(s): {time.day}</p>
                        <p>Created At: {time.created_at}</p>
                        <p>Updated At: {time.updated_at}</p>
                    </div>
                ))
            ) : (
                <p>No holding times available</p>
            )}
        </div>
    );
}

export default HoldingTimes;